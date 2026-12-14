package = "lua-resty-ecscrm"
version = "0.5.0-2"

source = {
    -- 实际仓库（私有 Gitea/Gogs，SSH 协议）；无 tag，按 main 分支取源
    url = "git+ssh://git@tom2nonames/tom2nonames/lua-resty-ecscrm.git",
    branch = "main",
}

description = {
    summary = "EC (亿客 CRM) Open API v2 client library for OpenResty",
    detailed = [[
        lua-resty-ecscrm 是基于 OpenResty 的 EC（亿客 CRM）开放平台 API v2 调用库。

        特性：
        - 三种认证模式：标准签名 / 第三方 Token 签名 / 直接 Token
        - MD5 签名（X-Ec-Sign）与毫秒时间戳自动生成
        - AES-128/192/256-ECB 加密传输（X-Ec-Encryption-Type: AES）
        - 客户端限流守卫（300/min、50000/day/接口、200000/day、3s 同参去重）
        - 指数退避重试与签名过期（1008）自动重签重发
        - 统一响应解析与错误模型（EcError）
        - 主动推送接收端（验签 + type 分发）

        文档：https://open.workec.com/newdoc/
    ]],
    homepage = "https://github.com/ecscrm/lua-resty-ecscrm",
    license = "Apache-2.0",
}

dependencies = {
    "lua-resty-http = 0.17.2",
    -- "lua-resty-string >= 0.13",
}

build = {
    type = "builtin",
    modules = {
        ["resty.ecscrm"] = "lib/resty/ecscrm/init.lua",
        ["resty.ecscrm.sign"] = "lib/resty/ecscrm/sign.lua",
        ["resty.ecscrm.errors"] = "lib/resty/ecscrm/errors.lua",
        ["resty.ecscrm.response"] = "lib/resty/ecscrm/response.lua",
        ["resty.ecscrm.crypto"] = "lib/resty/ecscrm/crypto.lua",
        ["resty.ecscrm.util"] = "lib/resty/ecscrm/util.lua",
        ["resty.ecscrm.enums"] = "lib/resty/ecscrm/enums.lua",
        ["resty.ecscrm.rate_limit"] = "lib/resty/ecscrm/rate_limit.lua",
        ["resty.ecscrm.request"] = "lib/resty/ecscrm/request.lua",
        ["resty.ecscrm.customer"] = "lib/resty/ecscrm/customer.lua",
        ["resty.ecscrm.contact"] = "lib/resty/ecscrm/contact.lua",
        ["resty.ecscrm.track"] = "lib/resty/ecscrm/track.lua",
        ["resty.ecscrm.task"] = "lib/resty/ecscrm/task.lua",
        ["resty.ecscrm.task_rule"] = "lib/resty/ecscrm/task_rule.lua",
        ["resty.ecscrm.todo"] = "lib/resty/ecscrm/todo.lua",
        ["resty.ecscrm.push"] = "lib/resty/ecscrm/push.lua",
        ["resty.ecscrm.callback"] = "lib/resty/ecscrm/callback.lua",
        ["resty.ecscrm.sign_sha256"] = "lib/resty/ecscrm/sign_sha256.lua",
        ["resty.ecscrm.org"] = "lib/resty/ecscrm/org.lua",
        ["resty.ecscrm.config"] = "lib/resty/ecscrm/config.lua",
        ["resty.ecscrm.stat"] = "lib/resty/ecscrm/stat.lua",
        ["resty.ecscrm.tag"] = "lib/resty/ecscrm/tag.lua",
        ["resty.ecscrm.lead"] = "lib/resty/ecscrm/lead.lua",
        ["resty.ecscrm.ai"] = "lib/resty/ecscrm/ai.lua",
        ["resty.ecscrm.order"] = "lib/resty/ecscrm/order.lua",
        ["resty.ecscrm.fields"] = "lib/resty/ecscrm/fields.lua",
        ["resty.ecscrm.tenant"] = "lib/resty/ecscrm/tenant.lua",
        ["resty.ecscrm.wecom"] = "lib/resty/ecscrm/wecom.lua",
    },
}
