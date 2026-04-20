const serviceUrl = 'https://time.geekbang.org/serv/v2/explore/all';
const servicePath = {
  'homePageContent': serviceUrl + 'wxmini/homePageContent', //商品首页信息
  'homePageBelowContent':
      serviceUrl + 'wxmini/homePageBelowConten', //商城首页热卖商品信息
  'getCategory': serviceUrl + 'wxmini/getCategory', //商城类别信息
  'getMallGoods': serviceUrl + 'wxmini/getMallGoods', //分类商品列表
  'getGoodDetailById': serviceUrl + 'wxmini/getGoodDetailById', //商品详情
};
