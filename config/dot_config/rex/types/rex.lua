---@meta
-- LuaLS definitions for Rex's `rex` global, written from
-- https://www.superlogical.com/rex/docs/reference/lua (Rex 1.0.x).
-- Never loaded by Rex itself.

---@alias rex.ArgType "string"|"number"|"integer"|"boolean"|"object"|"array"|"any"|"string?"|"number?"|"integer?"|"boolean?"|"object?"|"array?"|"any?"

---@class rex.Context
---@field session_id? string
---@field block_id? string
---@field client_id? string
---@field origin? "key"|"event"|"timer"|string
---@field server? string

---@class rex.KeyEvent
---@field keybinding string the key that was pressed
---@field prefix? string[] for a sequence, the keys before it

---@class rex.ActionSpec
---@field name string lowercase letters, digits and underscores
---@field title string shown in the command palette
---@field run fun(ctx: rex.Context, args: table): any
---@field description? string
---@field category? string defaults to "Actions"
---@field keywords? string
---@field args? table<string, rex.ArgType>|table argument types, or a JSON Schema
---@field repeats? boolean run again while the key is held

---@class rex.Binding
---@field key string
---@field mode? string
---@field action? string
---@field fn? function
---@field args? table
---@field source string

---@class rex.ModeInfo
---@field name string
---@field exclusive boolean
---@field source string

---@class rex.Rex
---@field session rex.SessionApi
---@field client rex.ClientApi
---@field block rex.BlockApi
---@field ui rex.UiApi
---@field exec rex.ExecApi
---@field layout rex.LayoutApi
---@field json rex.JsonApi
---@field match rex.MatchApi
---@field args? table script only
---@field session_id? string script only
---@field block_id? string script only
---@field client_id? string script only
rex = {}

-- Key bindings

---Binds a key (or `a>b` sequence, optionally `mode/` prefixed) to an action or function.
---@param key string
---@param action string|fun(ctx: rex.Context, ev: rex.KeyEvent): boolean?
---@param args? table
function rex.bind(key, action, args) end

---Removes bindings of a key, a whole mode (`{ mode = name }`), or one binding from `rex.bindings`.
---@param key string|{ mode: string }|rex.Binding
---@param target? string|function
---@return integer removed
function rex.unbind(key, target) end

---@param name string
---@param options? { exclusive?: boolean }
function rex.mode(name, options) end

---@param filter? { key?: string, mode?: string, action?: string }
---@return rex.Binding[]
function rex.bindings(filter) end

---@return rex.ModeInfo[]
function rex.modes() end

-- Actions

---@param spec rex.ActionSpec
function rex.action(spec) end

---Runs an action and returns its result, or nil and an error message.
---@param name string
---@param args? table
---@return any result
---@return string? err
function rex.invoke(name, args) end

---Calls any server method by its full name.
---@param method string
---@param args? table
---@return table? result
---@return string? err
function rex.call(method, args) end

-- Hosts and other servers

---@param spec { label: string, endpoints?: string[], endpoint?: string, id?: string, icon?: string }
function rex.host(spec) end

---@return string[]
function rex.servers() end

---@class rex.ServerHandle
---@field session rex.SessionApi
---@field block rex.BlockApi
---@field call fun(method: string, args?: table): table?, string?

---@param label string
---@return rex.ServerHandle
function rex.server(label) end

-- Settings

---@param key string dotted setting name
---@param value boolean|number|string|table
function rex.set(key, value) end

-- Events, timers and logging (scripts run with `rex do`)

---@param event string
---@param fn fun(ctx: rex.Context, ev: table)
function rex.on(event, fn) end

---@param event string
---@param filter? table|fun(ev: table, ctx: rex.Context): boolean
---@param timeout? number
---@return table? ev
---@return rex.Context|"timeout"|nil ctx
function rex.wait(event, filter, timeout) end

---@param seconds number
function rex.sleep(seconds) end

---@param code? integer
function rex.stop(code) end

---@class rex.Timer
local Timer = {}
function Timer:cancel() end
---@return boolean
function Timer:active() end

---@param seconds number
---@param fn fun(ctx: rex.Context)
---@return rex.Timer
function rex.after(seconds, fn) end

---@param seconds number
---@param fn fun(ctx: rex.Context)
---@return rex.Timer
function rex.every(seconds, fn) end

---@param level "debug"|"info"|"warn"|"error"|string
---@param message? string
function rex.log(level, message) end

-- rex.session / rex.client: any method name is forwarded to the server

---@class rex.SessionApi
---@field [string] fun(args?: table): table?, string?
---@field view fun(args?: table): table?, string?
---@field list_blocks fun(args?: table): table?, string?
---@field list_clients fun(args?: table): table?, string?
---@field describe_block fun(args?: table): table?, string?
---@field new_window fun(args?: table): table?, string?
---@field new_split fun(args?: table): table?, string?
---@field new_block fun(args?: table): table?, string?
---@field new_layer fun(args?: table): table?, string?
---@field close_window fun(args?: table): table?, string?
---@field close_layer fun(args?: table): table?, string?
---@field move_block fun(args?: table): table?, string?
---@field swap_blocks fun(args?: table): table?, string?
---@field detach_block fun(args?: table): table?, string?
---@field float_block fun(args?: table): table?, string?
---@field zoom_block fun(args?: table): table?, string?
---@field resize_pane fun(args?: table): table?, string?
---@field resize_layer fun(args?: table): table?, string?
---@field set_layer_state fun(args?: table): table?, string?
---@field raise_layer fun(args?: table): table?, string?
---@field lower_layer fun(args?: table): table?, string?
---@field move_window fun(args?: table): table?, string?
---@field focus_block fun(args?: table): table?, string?
---@field focus_window fun(args?: table): table?, string?
---@field focus_direction fun(args?: table): table?, string?
---@field focus_next_pane fun(args?: table): table?, string?
---@field focus_previous_pane fun(args?: table): table?, string?
---@field focus_next_window fun(args?: table): table?, string?
---@field focus_previous_window fun(args?: table): table?, string?
---@field set_label fun(args?: table): table?, string?
---@field set_window_label fun(args?: table): table?, string?
---@field set_block_label fun(args?: table): table?, string?
---@field own_block fun(args?: table): table?, string?
---@field disown_block fun(args?: table): table?, string?
---@field attach fun(args?: table): table?, string?
---@field detach fun(args?: table): table?, string?
---@field help fun(args?: table): table?, string?

---@class rex.ClientApi
---@field [string] fun(args?: table): table?, string?
---@field perform fun(args: { action: string, args?: table, client_id?: string }): table?, string?
---@field inspect fun(args?: table): table?, string?
---@field set_label fun(args: { label: string }): table?, string?
---@field undo_close fun(args?: table): table?, string?
local ClientApi = {}

---Asks the client to perform one of its own actions; in an action they run after `run` returns.
---@param name string
---@param args? table
function ClientApi.queue(name, args) end

-- Blocks

---@class rex.BlockHandle
---@field id string
---@field session_id string
---@field [string] fun(self: rex.BlockHandle, args?: table): table?, string?
local BlockHandle = {}

---@param args? table
---@return table? result
---@return string? err
function BlockHandle:close(args) end

---@param ev table
---@return boolean delivered
function BlockHandle:event(ev) end

---@param name string
---@param args? table
---@return table? result
---@return string? err
function BlockHandle:call(name, args) end

---Returns a handle on one block: the current one, or a block ID or label.
---@class rex.BlockApi
---@overload fun(target?: string, creator?: string): rex.BlockHandle?, string?
local BlockApi = {}

---@param creator string e.g. "com.superlogical.terminal"
---@param method string
---@param args? table
---@return table? result
---@return string? err
function BlockApi.call(creator, method, args) end

-- Custom UI (inside an action's run only)

---@class rex.InputOptions
---@field title string
---@field placeholder? string
---@field value? string
---@field confirm? string
---@field timeout? number seconds, default 300, at most 3600

---@class rex.PickItem
---@field id string
---@field title? string
---@field subtitle? string
---@field icon? string
---@field detail? string
---@field selected? boolean

---@class rex.PickOptions: rex.InputOptions
---@field items (string|rex.PickItem)[]
---@field multiple? boolean
---@field allow_other? boolean

---@alias rex.NoAnswer "cancelled"|"timeout"|"no_client"|"unsupported"|"busy"|"failed"

---@class rex.UiApi
local UiApi = {}

---@param opts rex.InputOptions
---@return string? text
---@return rex.NoAnswer? reason
---@return string? detail
function UiApi.input(opts) end

---@param opts rex.PickOptions
---@return string|string[]|{ text: string }|nil choice
---@return rex.NoAnswer? reason
---@return string? detail
function UiApi.pick(opts) end

-- Running commands

---@class rex.ExecOptions
---@field cwd? string
---@field env? table<string, string|false>
---@field clear_env? boolean
---@field stdin? string|boolean
---@field timeout? number
---@field stdout? false|fun(chunk: string)
---@field stderr? false|fun(chunk: string)
---@field text? boolean
---@field detach? boolean `rex.exec.start` only

---@class rex.ExecResult
---@field code integer -1 if a signal ended it
---@field signal? string
---@field stdout string
---@field stderr string
---@field timed_out boolean
---@field ok boolean

---@class rex.ProcessHandle
---@field pid integer
local ProcessHandle = {}
---@param seconds? number
---@return rex.ExecResult|nil result
---@return "timeout"|nil err
function ProcessHandle:wait(seconds) end
---@param data string
---@return true|nil ok
---@return string? err
function ProcessHandle:write(data) end
function ProcessHandle:close_stdin() end
---@param signal? string|integer
function ProcessHandle:kill(signal) end
---@return boolean
function ProcessHandle:running() end

---@class rex.SessionExecOptions
---@field cwd? string
---@field block? string|rex.BlockHandle
---@field env? table<string, string|false>
---@field interactive? boolean
---@field timeout? number default 10
---@field max_bytes? integer

---@class rex.SessionExecResult
---@field code integer
---@field output string
---@field timed_out boolean
---@field truncated boolean
---@field ok boolean

---Runs a command on this machine and waits for it.
---@class rex.ExecApi
---@overload fun(argv: string[], opts?: rex.ExecOptions): rex.ExecResult?, string?
local ExecApi = {}

---@param argv string[]
---@param opts? rex.ExecOptions
---@return rex.ProcessHandle? handle
---@return string? err
function ExecApi.start(argv, opts) end

---Runs a command on the session's host, in a hidden terminal.
---@param argv string[]
---@param opts? rex.SessionExecOptions
---@return rex.SessionExecResult? result
---@return string? err
function ExecApi.session(argv, opts) end

-- Layouts

---@class rex.TerminalOptions
---@field command? string[]
---@field shell? string
---@field cwd? string
---@field initial_input? string
---@field exit? { on_completion?: boolean }

---@class rex.LayoutApi
local LayoutApi = {}

---@param spec { flavor: string, options?: rex.TerminalOptions|table }
---@return table layout
function LayoutApi.block(spec) end

---@param ratio number share given to `a`, 0 to 1
---@param a table
---@param b table
---@return table layout
function LayoutApi.horizontal(ratio, a, b) end

---@param ratio number share given to `a`, 0 to 1
---@param a table
---@param b table
---@return table layout
function LayoutApi.vertical(ratio, a, b) end

-- JSON

---@class rex.JsonApi
local JsonApi = {}

---@param value any
---@param opts? { indent?: boolean }
---@return string? text
---@return string? err
function JsonApi.encode(value, opts) end

---@param text string
---@return any value
---@return string? err
function JsonApi.decode(text) end

-- Matchers for resume rules

---@class rex.Matcher
---@overload fun(opts?: { prefix?: string }): rex.Matcher

---@class rex.MatchApi
---@field uuid rex.Matcher
---@field id rex.Matcher
---@field name rex.Matcher
---@field any rex.Matcher
local MatchApi = {}

---@param dir string absolute or starting with ~
---@return rex.Matcher
function MatchApi.under(dir) end
