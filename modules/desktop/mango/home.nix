{ inputs, ... }:
{
  flake.homeModules.mango = {
    imports = [ inputs.mangowm.hmModules.mango ];
    wayland.windowManager.mango = {
      enable = true;
      extraConfig = ''
        tag_rule=id:1,layout_name:tile
        tag_rule=id:2,layout_name:tile
        tag_rule=id:3,layout_name:tile
        tag_rule=id:4,layout_name:tile
        tag_rule=id:5,layout_name:tile
        tag_rule=id:6,layout_name:tile
        tag_rule=id:7,layout_name:tile
        tag_rule=id:8,layout_name:vertical_scroller
        tag_rule=id:9,layout_name:scroller

        bind=SUPER,space,togglefloating
        mousebind=SUPER,btn_left,moveresize,curmove
        mousebind=SUPER,btn_right,moveresize,curresize

        bind=SUPER,Return,spawn,ghostty
        bind=SUPER+SHIFT,c,killclient,
        bind=SUPER,r,spawn,noctalia msg panel-toggle launcher
        bind=SUPER+SHIFT,r,reload_config
        bind=SUPER+SHIFT,e,quit,

        bind=SUPER,Left,focusdir,left
        bind=SUPER,Down,focusdir,down
        bind=SUPER,Up,focusdir,up
        bind=SUPER,Right,focusdir,right

        bind=SUPER+SHIFT,Left,exchange_client,left
        bind=SUPER+SHIFT,Down,exchange_client,down
        bind=SUPER+SHIFT,Up,exchange_client,up
        bind=SUPER+SHIFT,Right,exchange_client,right

        bind=SUPER,1,view,1
        bind=SUPER,2,view,2
        bind=SUPER,3,view,3
        bind=SUPER,4,view,4
        bind=SUPER,5,view,5
        bind=SUPER,6,view,6
        bind=SUPER,7,view,7
        bind=SUPER,8,view,8
        bind=SUPER,9,view,9
        bind=SUPER,0,view,10

        bind=SUPER+SHIFT,1,tag,1
        bind=SUPER+SHIFT,2,tag,2
        bind=SUPER+SHIFT,3,tag,3
        bind=SUPER+SHIFT,4,tag,4
        bind=SUPER+SHIFT,5,tag,5
        bind=SUPER+SHIFT,6,tag,6
        bind=SUPER+SHIFT,7,tag,7
        bind=SUPER+SHIFT,8,tag,8
        bind=SUPER+SHIFT,9,tag,9
        bind=SUPER+SHIFT,0,tag,10

        border_px=0
        blur=1
        border_radius = 12

        exec_once = udiskie &
        exec_once = noctalia
        monitor_rule=serial:953300A615W01,height:1080,width:1920,refresh:60,,x:1920,y:0
        source=/home/clemmie/.config/mango/noctalia.conf
      '';

    };
  };
}
