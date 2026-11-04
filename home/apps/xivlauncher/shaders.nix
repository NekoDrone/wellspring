{ lib, pkgs }:
let
  fromGitHub =
    {
      owner,
      repo,
      rev,
      hash,
      ...
    }@args:
    {
      src = pkgs.fetchFromGitHub {
        inherit
          owner
          repo
          rev
          hash
          ;
        name = "reshade-${repo}-${builtins.substring 0 7 rev}";
      };
    }
    // removeAttrs args [
      "owner"
      "repo"
      "rev"
      "hash"
    ];
in
{
  # https://github.com/gposingway/gposingway
  gposingway = fromGitHub {
    owner = "gposingway";
    repo = "gposingway";
    rev = "734dfd7b5fe825d72c90c04dbf77de78dba8b552";
    hash = "sha256-DqCN9BR65I+1AMTnb/FIf3N5kxtQpKpwgV0EfVADRyM=";
    shaderDir = "reshade-shaders/Shaders";
    textureDir = "reshade-shaders/Textures";
  };

  # https://github.com/ipsusu/IpsuShade
  ipsushade = fromGitHub {
    owner = "ipsusu";
    repo = "IpsuShade";
    rev = "e14388f190e1dc5de460ae11e7f0e9b780c8f308";
    hash = "sha256-WWCl7yaUz33zFD8e7F2XIDUV6mLplYcdlWFRiBxIxE0=";
    shaderDir = "reshade-shaders/Shaders";
    textureDir = "reshade-shaders/Textures";
  };

  # EffectPackages.ini (list branch),
  base = map fromGitHub [
    {
      owner = "crosire";
      repo = "reshade-shaders";
      rev = "fd0022170615ce0d8162d219bff07232fa6dd84f";
      hash = "sha256-etLUys7rIxZzEdvT6Kmj593+G/UaJWpHdSSnfMZWZTg=";
    }
    {
      owner = "CeeJayDK";
      repo = "SweetFX";
      rev = "93ddf39b357f5da534ed6d34ba4ec8cc7dcfa361";
      hash = "sha256-7swuvINU8FvzT6SHj1U7av6H7p7Dxh5h0el7K7yUluE=";
    }
    {
      owner = "crosire";
      repo = "reshade-shaders";
      rev = "bcb5ba54199f4455026dd8ba66dc1b74461d3152";
      hash = "sha256-R8H127h/xiIgAogh6KjOA3Yg3A0dp6s6EjVnlnN1rRQ=";
    }
    {
      owner = "FransBouma";
      repo = "OtisFX";
      rev = "193aa0bf07ee82fbd5f142b5b813b19c5d169745";
      hash = "sha256-vP9on1fXVuP5zrEUU3tPNlTkftI7V84YPLebdNk2Yo0=";
      installDir = "OtisFX";
    }
    {
      owner = "BlueSkyDefender";
      repo = "Depth3D";
      rev = "2d028c76aed6c507ee1983f3efd76a618f5ed797";
      hash = "sha256-pXXKkbOLhIa5+VpKDi2eh21l1Ec5QOrDvSRmNrr9Gag=";
      installDir = "Depth3D";
    }
    {
      owner = "luluco250";
      repo = "FXShaders";
      rev = "76365e35c48e30170985ca371e67d8daf8eb9a98";
      hash = "sha256-Ig8LyICXeo60Xq+4AfVh9FV904pMBPoQ0beUSLi48hY=";
      installDir = "FXShaders";
    }
    {
      owner = "Daodan317081";
      repo = "reshade-shaders";
      rev = "f01ddb6f3dce6a8fb75ffb9fee878a1489edfc16";
      hash = "sha256-69jgQfuoV7pObUdSFCwDJzvWR8ijAX9W8TzJR+yIl44=";
      installDir = "Daodan";
    }
    {
      owner = "brussell1";
      repo = "Shaders";
      rev = "3869218ea004d4d7d5c596fbb6179e2d38c0cc55";
      hash = "sha256-RjgB+cM2VSk6dhoelv1YReKgcrW0iq0Ua7NXmV0QipY=";
      installDir = "brussell";
    }
    {
      owner = "Fubaxiusz";
      repo = "fubax-shaders";
      rev = "d902cc2e8216f10801019b02b09f7bd55449fd79";
      hash = "sha256-901Nia6BVBeioUlMEy9FphX+SShEsWjhg63xSSMMjBc=";
      installDir = "Fubax";
    }
    {
      owner = "martymcmodding";
      repo = "qUINT";
      rev = "98fed77b26669202027f575a6d8f590426c21ebd";
      hash = "sha256-nPraJgxDm1N9FIhrv0msI3B3it8uyzk6YoX25WY27gE=";
      installDir = "qUINT";
    }
    {
      owner = "AlucardDH";
      repo = "dh-reshade-shaders";
      rev = "0783b8fde77df48412d79070be7de4bc3743b898";
      hash = "sha256-Dlml1zLy2BF5UWXq6ojhaoenCULjE4woN0xunLPIJiY=";
      installDir = "DH";
    }
    {
      owner = "Radegast-FFXIV";
      repo = "Warp-FX";
      rev = "ceb4cfe48b688126b891920259fe11745dd0ac32";
      hash = "sha256-de5M8/zhHQzro1/nN8KBE0Vu2tfocVoqux8r2T8GKVQ=";
      installDir = "Warp-FX";
    }
    {
      owner = "prod80";
      repo = "prod80-ReShade-Repository";
      rev = "1c2ed5b093b03c558bfa6aea45c2087052e99554";
      hash = "sha256-EM9WxpbN0tUB9yjZFwWtY1l8um7jvMfC2eenEl2amF8=";
      installDir = "PD80";
    }
    {
      owner = "originalnicodr";
      repo = "CorgiFX";
      rev = "c4cfbf9dd37f41bdd776688b6cc4c8157ce8e5c0";
      hash = "sha256-smW+A16epcpnYtp9rDe/T2VYGeo+Vr/yMiUu73QXxw0=";
      installDir = "CorgiFX";
    }
    {
      owner = "LordOfLunacy";
      repo = "Insane-Shaders";
      rev = "19397d503e2fbf1ad2cbedb35fbf2ee84a32e3ec";
      hash = "sha256-2tP0huDz+DBe9GusI2levldx4ilSapePjjiUCEGqOn8=";
      installDir = "Insane-Shaders";
    }
    {
      owner = "LordKobra";
      repo = "CobraFX";
      rev = "bf9295a7bb8ad1bc375aefc83ea447536b322e9a";
      hash = "sha256-vbmP2/aM28cxPL6IwkFKm6sbtMOyodvlLwySm3F7T0c=";
      installDir = "CobraFX";
    }
    {
      owner = "BlueSkyDefender";
      repo = "AstrayFX";
      rev = "59bae8b33e34f37a8e521e666864085ccbf08535";
      hash = "sha256-Lgm6QqNnL9sdJ8fCuBguezW7WScYcdmpEnxMChCpjko=";
      installDir = "AstrayFX";
    }
    {
      owner = "akgunter";
      repo = "crt-royale-reshade";
      rev = "7ca7f7cbb7e7d016ca1756d0855879c3b7d0cc05";
      hash = "sha256-6pjAWXRbT9TSqpTg8bKWua/RJ4PAXKA9+dkPEpVuEoE=";
      installDir = "CRT-Royale";
      shaderDir = "reshade-shaders/Shaders";
      textureDir = "reshade-shaders/Textures";
    }
    {
      owner = "Matsilagi";
      repo = "RSRetroArch";
      rev = "73dc21fcc9f1e1d6e4bf0f1c5c95b882078d474d";
      hash = "sha256-FPbTlDvqilfHTAUDMAuLOu5JrMdW5yyIv3XoB4terSw=";
      installDir = "RSRetroArch";
    }
    {
      owner = "retroluxfilm";
      repo = "reshade-vrtoolkit";
      rev = "4b62eb19623b6926040d5c17bb0ea9e9b9918c95";
      hash = "sha256-JigRukqmdcLhq6FflZoeXT84zq+JB74LGPrro9ixOEo=";
      installDir = "VRToolkit";
    }
    {
      owner = "AlexTuduran";
      repo = "FGFX";
      rev = "dc5c60e6a2928983277fde979d255dea5b92bb84";
      hash = "sha256-FS4q7NNgnrcovlNTX3c4kYMlsIRhLOmfRWkdH7ayoDk=";
      installDir = "FGFX";
    }
    {
      owner = "papadanku";
      repo = "CShade";
      rev = "2b220380477c9b227acb9201e31c23f5c6669ba5";
      hash = "sha256-OEygUGku02tauQHrkosQZ8GdIz7fgHzNle2lRlFzoCU=";
      installDir = "CShade";
      shaderDir = "shaders";
    }
    {
      owner = "EndlesslyFlowering";
      repo = "ReShade_HDR_shaders";
      rev = "b1ada21b27666aa0703c6f9b9d83c389e92063a1";
      hash = "sha256-ROZq1+eemm8+Vc/k6/8wYBGCR5cPye5O6YbtwGr/MN4=";
      installDir = "ReShade_HDR_shaders";
    }
    {
      owner = "martymcmodding";
      repo = "iMMERSE";
      rev = "f57d3afa1ebe5d1fd6152d4f6fb9a2e75bd1d1cb";
      hash = "sha256-xw92HIZVQx1H2h9/PYIPt5v7ew+NnxIf8lYcPM0PjVs=";
      installDir = "iMMERSE";
    }
    {
      owner = "vortigern11";
      repo = "vort_Shaders";
      rev = "b410b9f0c0fbb83c8cb42164aaf1655fab386f4a";
      hash = "sha256-8Xf5RJbhacrpylZRwnrmgmP/06BqM/ulN/YLE+4uJ9g=";
      installDir = "vort_Shaders";
    }
    {
      owner = "liuxd17thu";
      repo = "BX-Shade";
      rev = "f012a325db7a892194b6465b4ea64e32879af722";
      hash = "sha256-mvHa7NF7LQ5go2pekHbuPBZXgEBKxo28n4YxztcCWTg=";
      installDir = "BX-Shade";
    }
    {
      owner = "IAmTreyM";
      repo = "SHADERDECK";
      rev = "0a5eb37b1881c25f30c938c8b3f07a44406fff60";
      hash = "sha256-8duF5BZHFU8+s1w9lCyfeTr0Ev6ssuCWy8S7tT/ktaE=";
      installDir = "SHADERDECK";
    }
    {
      owner = "martymcmodding";
      repo = "METEOR";
      rev = "d5f372384823b0c518f0480a611b1699c6836dda";
      hash = "sha256-bLyXmq8IplA08ogRqxB5L/FZcl1aAd6RVbMCcve2W4o=";
      installDir = "METEOR";
    }
    {
      owner = "AnastasiaGals";
      repo = "Ann-ReShade";
      rev = "4aa95ee758ea0b984da93fe72788343b36a3e9b8";
      hash = "sha256-EG5YkEk0h24kuNIhQljGCA2taOSB5WOP1LwQmT6Bp7c=";
      installDir = "Ann-ReShade";
    }
    {
      owner = "Filoppi";
      repo = "PumboAutoHDR";
      rev = "915ae162c7dc134a1835355507e2bf0a3fc2bd4e";
      hash = "sha256-I28FLyMEihLhE7ydRZjbkGnWFYHF3vh8cyCNBuEld8k=";
    }
    {
      owner = "Zenteon";
      repo = "ZenteonFX";
      rev = "9fe75bdbaddc84ea5aab5d58fee83a2b9659f771";
      hash = "sha256-rxrfR3obAhoNEkX3kjRjiEGsoXzazizEclXSnZGXNk0=";
      installDir = "ZenteonFX";
    }
    {
      owner = "Mortalitas";
      repo = "GShade-Shaders";
      rev = "99abfa46d4b2ccd3810f7c09ccd776974eead9bc";
      hash = "sha256-LF3W8CB+S7Do/vLbLT4muifwxo1Ih3ii8gQDn/tmEKc=";
      installDir = "GShade-Shaders";
    }
    {
      owner = "PthoEastCoast";
      repo = "Ptho-FX";
      rev = "b82b9551cc44d8682c43bbf71fdeced3645e1b28";
      hash = "sha256-ckiMsqM9Lm3nD8MvtTaKApyC/pZ6XVbvVLc+/nRWG04=";
      installDir = "Ptho-FX";
    }
    {
      owner = "GimleLarpes";
      repo = "potatoFX";
      rev = "f55a022121688ce9e0d4534f676f1300f14dcb90";
      hash = "sha256-z0R0erjzBlfScaBX6IZE/0zQPU8eHph6fAp9fV/acLU=";
      installDir = "potatoFX";
    }
    {
      owner = "nullfrctl";
      repo = "reshade-shaders";
      rev = "3291901b39693b310fa4bf286dcc4e0495759021";
      hash = "sha256-WQTb4UJnZ9QUfFmlA+JZ+s/UCbmu0HNNoWkqDo/uuMY=";
      installDir = "Anagrama";
    }
    {
      owner = "MaxG2D";
      repo = "ReshadeSimpleHDRShaders";
      rev = "c65253488d323a849f52c9495c197823b5c590f5";
      hash = "sha256-DvSNXndWwigyZDWNqrj0g/1/Y47DRslvP22fUtzwSWY=";
      installDir = "MaxG3D";
    }
    {
      owner = "BarbatosBachiko";
      repo = "Reshade-Shaders";
      rev = "1adf127d81fc0fdb9941bfb32a93fb46cc594770";
      hash = "sha256-+h5YrcehnORRJhTvXclvxPOFUzemTjGWL2Pws3OP+gE=";
      installDir = "Barbatos";
    }
    {
      owner = "smolbbsoop";
      repo = "smolbbsoopshaders";
      rev = "0237ff4f268e6c4495788ca1409cf38e2b63e589";
      hash = "sha256-ib/r2cLEqIT9qH8839Rc3zl2VvJ9Xs7MwyyKBWk4Iec=";
      installDir = "smolbbsoop";
    }
    {
      owner = "yplebedev";
      repo = "BFBFX";
      rev = "51bf5d91d4bdaef677e3a47c0e8e29cee95e510b";
      hash = "sha256-ktmonIiY2CbHF6GTJ9WXCgKY7UUOpd4AhIt83I2BJzU=";
      installDir = "BFBFX";
      shaderDir = "reshade-shaders/Shaders";
      textureDir = "reshade-shaders/Textures";
    }
    {
      owner = "outmode";
      repo = "rendepth-reshade";
      rev = "8a6ba194093e6ff48d0c282f2f2e80957d9e9992";
      hash = "sha256-aR292yFoSRVl+Hj9i/gYPB6VQWpQtSwSswgUVHT/IXo=";
      installDir = "Rendepth";
    }
    {
      owner = "P0NYSLAYSTATION";
      repo = "Scaling-Shaders";
      rev = "272ab2d1d481fe3ab6c80b0871e36e04b730c1fe";
      hash = "sha256-oI/0H5YzeEIydgIfXhSz6gAwMlqUCA9JVxXi32XWy4E=";
      installDir = "Retro Shaders";
    }
    {
      owner = "umar-afzaal";
      repo = "LumeniteFX";
      rev = "c2a2a9ca74c09feb7cfd8b7f9a9e0b9bba85b01c";
      hash = "sha256-fZlLSDY57b/jr7zOKMEUmU9SSGs6bdzKrYM8GD1oL6c=";
      installDir = "LumeniteFX";
    }
    {
      owner = "JakobPCoder";
      repo = "Reshade-Shades";
      rev = "d5378b1e13d6f06cd5e2d8b4ec08105f7bba313c";
      hash = "sha256-kiGnSNyxBRr7ht4RG8FCOwJmgVan4P0AD38sHslIxBU=";
      installDir = "Shades";
    }
    {
      owner = "vertver";
      repo = "verfx";
      rev = "8468c50db286454e38b04dae7a6d3c144e9fe434";
      hash = "sha256-AjVFJudAIhaoneWSKJRLKslCi3mUDXuLjxY+Jaut0FI=";
      installDir = "verfx";
    }
    {
      owner = "dwojtasik";
      repo = "UniqFX";
      rev = "a957f17d876859ef513df2c0732a1d7e1d98eb6e";
      hash = "sha256-ZwTXMgjsr0jZBHpD8IzJj5n5Kfubkk8seJ/wWGiVlpg=";
    }
  ];
}
