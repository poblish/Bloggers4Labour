<%-- 
    Document   : index
    Created on : Jul 26, 2008, 5:47:59 PM
    Author     : andrewregan
--%>

<%@page contentType="text/html" pageEncoding="MacRoman"%>



<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Strict//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-strict.dtd">
<html xmlns="http://www.w3.org/1999/xhtml" xml:lang="en" lang="en">
<head>
	<title>Bloggers4Labour 2008</title>
	<meta name="description" content="Uniting all Labour-supporting bloggers (and web sites) under one roof" />
	<meta name="keywords" content="Labour, Blogger, Web log, Andrew Regan, Hove, Councillor, MP, MEP, AM, Scottish Parliament, British, Celia Barlow" />
	<meta name="author" content="Andrew Regan, Hove CLP" />
	<meta http-equiv="Content-Script-Type" content="text/javascript" />

	<meta http-equiv="Content-Style-Type" content="text/css" />

	<meta http-equiv="Content-Type" content="text/html; charset=UTF-8" />
<meta name="MSSmartTagsPreventParsing" content="true" />
<meta name="generator" content="Blogger" />
<link rel="alternate" type="application/atom+xml" title="Bloggers4Labour - Atom" href="http://www.bloggers4labour.org/atom.xml" />
<link rel="alternate" type="application/rss+xml" title="Bloggers4Labour - RSS" href="http://www.bloggers4labour.org/rss.xml" />
<link rel="service.post" type="application/atom+xml" title="Bloggers4Labour - Atom" href="http://www.blogger.com/feeds/10883926/posts/default" />
<link rel="EditURI" type="application/rsd+xml" title="RSD" href="http://www.blogger.com/rsd.g?blogID=10883926" />

<link rel="alternate" type="application/atom+xml" title="All articles from Bloggers4Labour" href="http://www.bloggers4labour.org/servlet/b4l_main?rss=true" />

<meta name="ICBM" content="50.828012, -0.166198" />
<meta name="DC.title" content="Bloggers4Labour" />
<link rel="stylesheet" href="http://www.bloggers4labour.org/css/b4l_2006.css" type="text/css" />
<link rel="start" href="http://www.bloggers4labour.org" title="Bloggers4Labour Home page" />
<link rel="feedList" type="application/opml+xml" title="Bloggers4Labour Feeds (OPML)" href="http://www.bloggers4labour.org/servlet/b4l_main?opml=true" />

<link rel="stylesheet" href="http://localhost:8080/shindig-server-1-SNAPSHOT/gadgets/files/container/gadgets.css">
<script type="text/javascript" src="http://localhost:8080/shindig-server-1-SNAPSHOT/gadgets/js/rpc.js?c=1&debug=1"></script>
<script type="text/javascript" src="http://localhost:8080/shindig-server-1-SNAPSHOT/gadgets/files/container/cookies.js"></script>
<script type="text/javascript" src="http://localhost:8080/shindig-server-1-SNAPSHOT/gadgets/files/container/util.js"></script>
<script type="text/javascript" src="http://localhost:8080/shindig-server-1-SNAPSHOT/gadgets/files/container/gadgets.js"></script>
<script type="text/javascript" src="http://localhost:8080/shindig-server-1-SNAPSHOT/gadgets/files/container/cookiebaseduserprefstore.js"></script>

<script type="text/javascript">
    var my = {};
    
    my.gadgetSpecUrls = [
	'http://b4l-gadgets.googlecode.com/svn/trunk/recommendationsGadget.xml',
	'http://b4l-gadgets.googlecode.com/svn/trunk/recentPostsGadget.xml',
	'http://b4l-gadgets.googlecode.com/svn/trunk/B4LBlogPostsGadget.xml'
    ];

    // This container lays out and renders gadgets itself.
    
    my.LayoutManager = function()
    {
	gadgets.LayoutManager.call(this);
    };
    
    my.LayoutManager.inherits(gadgets.LayoutManager);
    
    my.LayoutManager.prototype.getGadgetChrome = function(gadget)
    {
	var chromeId = 'gadget-chrome-' + gadget.id;
	return chromeId ? document.getElementById(chromeId) : null;
    };
    
    my.init = function()
    {
	gadgets.container.layoutManager = new my.LayoutManager();
    };
    
    my.renderGadgets = function()
    {
	for (var i = 0; i < my.gadgetSpecUrls.length; ++i)
	{
	    var gadget = gadgets.container.createGadget( {specUrl: my.gadgetSpecUrls[i]} );
	    gadget.setServerBase("http://localhost:8080/shindig-server-1-SNAPSHOT/gadgets/");

	    gadgets.container.addGadget(gadget);
	    gadgets.container.renderGadget(gadget);
	}
    };
</script>
</head>
<body onLoad="my.init();my.renderGadgets()">
  <h2>Bloggers4Labour 2008</h2>
  <div id="gadget-chrome-0" class="gadgets-gadget-chrome"></div>
  <div id="gadget-chrome-1" class="gadgets-gadget-chrome"></div>
  <div id="gadget-chrome-2" class="gadgets-gadget-chrome"></div>
</body>
</html>
