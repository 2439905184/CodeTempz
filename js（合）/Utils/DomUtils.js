class DomUtils
{
    // 清除所有子节点
    clearChildren (OlDom)
    {
        if (OlDom.hasChildNodes)
        {
            OlDom.innerHTML = "";
        }
    }
    /**获取子节点在父节点的位置
     *@param parent 父节点
      @param child 当前子节点  */ 
    getChildIndex (parent, child)
    {
        return Array.prototype.indexOf.call(parent.children, child);
    }
    /**
     * @param root ol或者li
     */
    jsonToLi (json,root) 
    {
        for(var key in json)
        {
            var li = document.createElement("li");
            var a = document.createElement("a");
            a.innerText = key
            a.href = json[key]
            li.appendChild(a);
            root.appendChild(li);
        }
    }
    // 把网页所有a标签设置为_blank跳转
    setAllLinksToBlank ()
    {
        var links = document.getElementsByTagName('a');
        for (var i = 0; i < links.length; i++) 
        {
          links[i].target = '_blank';
        }
    }
}