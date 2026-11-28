// charmed backgrounds use "nggh_background_charmed.png#<orientation icon>" as their icon
// the orientation icon is mirrored into a separate image placed behind the ring
var NgghCharmedIcon = {
	Marker: 'nggh_background_charmed.png#',
	// portrait is 58/56 of the icon and sits 1/56 right and up so its silver rim hides under the gold ring
	Scale: 58 / 56,
	OffsetX: 1 / 56,
	OffsetY: -1 / 56,
	Tracked: [],

	apply: function (_img)
	{
		var src = _img.getAttribute('src') || '';
		var index = src.indexOf(this.Marker);

		if (index < 0)
		{
			if (_img.ngghPortrait !== undefined)
				this.detach(_img);
			return;
		}

		var name = src.slice(index + this.Marker.length);
		var portrait = _img.ngghPortrait;

		if (portrait === undefined)
		{
			portrait = document.createElement('img');
			portrait.className = 'nggh-charmed-portrait';
			portrait.style.position = 'absolute';
			portrait.style.pointerEvents = 'none';
			portrait.style.transform = 'scaleX(-1)';
			portrait.style.webkitTransform = 'scaleX(-1)';
			_img.ngghPortrait = portrait;

			var self = this;
			_img.ngghOnLoad = function () { self.sync(_img); };
			_img.addEventListener('load', _img.ngghOnLoad);

			if (window.getComputedStyle(_img).position === 'static')
				_img.style.position = 'relative';
			if (_img.style.zIndex === '')
				_img.style.zIndex = '1';

			this.Tracked.push(_img);
		}

		var url = Path.GFX + 'ui/orientation/' + name + '.png';
		if (portrait.getAttribute('src') !== url)
			portrait.setAttribute('src', url);

		this.sync(_img);
	},

	detach: function (_img)
	{
		var portrait = _img.ngghPortrait;
		if (portrait.parentNode !== null)
			portrait.parentNode.removeChild(portrait);

		_img.removeEventListener('load', _img.ngghOnLoad);
		_img.style.position = '';
		_img.style.zIndex = '';
		delete _img.ngghPortrait;
		delete _img.ngghOnLoad;

		var index = this.Tracked.indexOf(_img);
		if (index >= 0)
			this.Tracked.splice(index, 1);
	},

	sync: function (_img)
	{
		var portrait = _img.ngghPortrait;
		var parent = _img.parentNode;

		if (parent === null)
			return;

		if (portrait.parentNode !== parent || portrait.nextSibling !== _img)
			parent.insertBefore(portrait, _img);

		var width = _img.offsetWidth;
		var height = _img.offsetHeight;

		if (width === 0 || height === 0)
		{
			portrait.style.display = 'none';
			return;
		}

		var sizeX = width * this.Scale;
		var sizeY = height * this.Scale;
		var left = _img.offsetLeft + (width - sizeX) / 2 + width * this.OffsetX;
		var top = _img.offsetTop + (height - sizeY) / 2 + height * this.OffsetY;

		portrait.style.display = '';
		portrait.style.left = left + 'px';
		portrait.style.top = top + 'px';
		portrait.style.width = sizeX + 'px';
		portrait.style.height = sizeY + 'px';
	},

	refresh: function ()
	{
		for (var i = this.Tracked.length - 1; i >= 0; --i)
		{
			var img = this.Tracked[i];

			if (!document.documentElement.contains(img))
				this.detach(img);
			else
				this.sync(img);
		}
	},

	scan: function (_root)
	{
		if (_root.nodeType !== 1)
			return;

		if (_root.tagName === 'IMG')
			this.apply(_root);

		var images = _root.getElementsByTagName('img');
		for (var i = 0; i < images.length; ++i)
			this.apply(images[i]);
	},

	init: function ()
	{
		var self = this;
		var Observer = window.MutationObserver || window.WebKitMutationObserver;

		setInterval(function () { self.refresh(); }, 250);

		if (Observer === undefined)
		{
			setInterval(function () { self.scan(document.body); }, 250);
			return;
		}

		new Observer(function (_mutations)
		{
			for (var i = 0; i < _mutations.length; ++i)
			{
				var mutation = _mutations[i];

				if (mutation.type === 'attributes')
				{
					if (mutation.target.tagName === 'IMG')
						self.apply(mutation.target);
					continue;
				}

				for (var j = 0; j < mutation.addedNodes.length; ++j)
					self.scan(mutation.addedNodes[j]);
			}
		}).observe(document.documentElement, { childList: true, subtree: true, attributes: true, attributeFilter: ['src'] });

		this.scan(document.documentElement);
	}
};

NgghCharmedIcon.init();
