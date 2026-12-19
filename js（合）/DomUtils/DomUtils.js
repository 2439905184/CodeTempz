class DomUtils
{
    // 清除Dom元素的所有子节点
    clearDomChild (OlDom)
    {
        if (OlDom.hasChildNodes)
        {
            OlDom.innerHTML = "";
        }
    }
}