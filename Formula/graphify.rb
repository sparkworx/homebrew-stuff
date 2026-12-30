class Graphify < Formula
  include Language::Python::Virtualenv

  desc "Turn any folder of code or docs into a queryable knowledge graph"
  homepage "https://github.com/Graphify-Labs/graphify"
  url "https://files.pythonhosted.org/packages/5a/4a/fbfa589080acb65dfd26724bf5f142f2d17c7620e4508e6f6f93f11ce35f/graphifyy-0.9.138.tar.gz"
  sha256 "333264daaa726ad95a01fd806bf48b0ab29f255d4674e9b5f51f159e786b36f5"
  license "MIT"

  livecheck do
    url :stable
    strategy :pypi
  end

  depends_on "cmake" => :build
  depends_on "maturin" => :build
  depends_on "ninja" => :build
  depends_on "rust" => :build
  depends_on "libyaml"
  depends_on "openssl@3"
  depends_on "python@3.14"

  resource "annotated-types" do
    url "https://files.pythonhosted.org/packages/e6/03/54b10bdbc876e04212438dcc5701ed3f5baa5c4ad0ab0af981ffb2479754/annotated_types-0.9.0.tar.gz"
    sha256 "11f17b0eb9a5cfd57c449c85cc6e642cd0f741ed77b0f9edd66b90d1b693aeb4"
  end

  resource "anthropic" do
    url "https://files.pythonhosted.org/packages/31/94/a4b57d2f5cf40b4c63b06320da3e382cd7c663b1ebcbdc572916ee46b5cb/anthropic-2.25.0.tar.gz"
    sha256 "9e0c638dd9a94676220197762e23d85757c2e176e58100b8a3d46d1e99dcd6b5"
  end

  resource "anyio" do
    url "https://files.pythonhosted.org/packages/ce/19/fa55962e25ecd5e897310590262162001f34e4e3b2f411864d1da59e66e1/anyio-4.17.0.tar.gz"
    sha256 "2515199c94f945303809de7ec0437b677bee5d6e3900542e3b2d3c437aa39a87"
  end

  resource "attrs" do
    url "https://files.pythonhosted.org/packages/9a/8e/82a0fe20a541c03148528be8cac2408564a6c9a0cc7e9171802bc1d26985/attrs-26.1.0.tar.gz"
    sha256 "d03ceb89cb322a8fd706d4fb91940737b6642aa36998fe130a9bc96c985eff32"
  end

  resource "certifi" do
    url "https://files.pythonhosted.org/packages/51/33/4cd27639502f010084bcef7a2036391dd637439901341ce1a530f36f6e51/certifi-2026.11.20.tar.gz"
    sha256 "af1cb240a8133f105aa52684a3a3258339d7f2fd0bd4e2812698ff5cf5588c4e"
  end

  resource "cffi" do
    url "https://files.pythonhosted.org/packages/9e/ef/008a1939e372c06329a3fce4279c02f328488f3526744906eeec3da7ad5f/cffi-2.1.1.tar.gz"
    sha256 "dd31f52ea1086513bb9df30f8fcee9b8918323ae067a3d5b78bc826a000712be"
  end

  resource "charset-normalizer" do
    url "https://files.pythonhosted.org/packages/c2/c3/cae6d3bdefd96a941ffc247c714ac4babc488a69012e11c058f6c17c6c47/charset_normalizer-3.5.3.tar.gz"
    sha256 "a250888753faa289e2997962fbb17c4960cbdb58575533ca6fceee68c224bdff"
  end

  resource "click" do
    url "https://files.pythonhosted.org/packages/45/37/edbf1b0707709013c0cf2e8317e03d97ed29bf4cac709fe328904ae92a38/click-8.5.1.tar.gz"
    sha256 "9bbfada76703fd1d784b83eea012e3e8c6a001a876543ef104fa56aaaeb072b4"
  end

  # cryptography: source on macOS, prebuilt manylinux wheel on Linux.
  #   macOS - upstream ships NO macOS x86_64 wheel for 49.0.0, so building the sdist
  #     against openssl@3 is the only way to cover Intel Macs (arm64 builds fine too).
  #   Linux - the sdist's cffi codegen step (build_openssl.py, run by the venv python
  #     during the Rust build) fails under Homebrew's bubblewrap build sandbox; upstream
  #     publishes manylinux abi3 wheels, so use those. manylinux2014 (glibc 2.17) is
  #     chosen for the broadest Linuxbrew compatibility.
  resource "cryptography" do
    livecheck do
      url "https://pypi.org/pypi/cryptography/json"
      strategy :json do |json|
        json.dig("info", "version")
      end
    end

    on_macos do
      url "https://files.pythonhosted.org/packages/e5/a7/3c9b78fd33e9c264b88fb9233dba784eb3516c892386b404f93e4cb5c68b/cryptography-51.0.1.tar.gz"
      sha256 "1f763c5bcb70bd3edcf94ba085ea576de3e1f8ca77703b7c06838a67762d7483"
    end
    on_linux do
      on_arm do
        url "https://files.pythonhosted.org/packages/a7/73/6be5b6f06254e4fbd438a809033da3b59d32211dad3a59b2f7745e7b9fe3/cryptography-51.0.1-cp311-abi3-manylinux2014_aarch64.manylinux_2_17_aarch64.whl"
        sha256 "51cc4746ce08b4c6eb6d923e2951e020f4caf4f42a9859a9e24a6fa9ca448536"
      end
      on_intel do
        url "https://files.pythonhosted.org/packages/58/f5/f32332f6ed7c4938c234a69c8a67bb6392fc9923374a7ebc05a405f96d4b/cryptography-51.0.1-cp311-abi3-manylinux2014_x86_64.manylinux_2_17_x86_64.whl"
        sha256 "aed7bd2c5880af4e8dca50e56433c2f796a024fd6320f6eec904e228fccecae9"
      end
    end
  end

  resource "docstring-parser" do
    url "https://files.pythonhosted.org/packages/e0/4d/f332313098c1de1b2d2ff91cf2674415cc7cddab2ca1b01ae29774bd5fdf/docstring_parser-0.18.0.tar.gz"
    sha256 "292510982205c12b1248696f44959db3cdd1740237a968ea1e2e7a900eeb2015"
  end

  resource "h11" do
    url "https://files.pythonhosted.org/packages/01/ee/02a2c011bdab74c6fb3c75474d40b3052059d95df7e73351460c8588d963/h11-0.16.0.tar.gz"
    sha256 "4e35b956cf45792e4caa5885e69fba00bdbc6ffafbfa020300e549b208ee5ff1"
  end

  resource "httpcore2" do
    url "https://files.pythonhosted.org/packages/ee/c4/98a56d2345696b70ce89f794e630dffbeb5629e2aa0387f6ee8974c52f0b/httpcore2-2.18.4.tar.gz"
    sha256 "f8f285fb4c43aa6225502cedc15e12f0f92f1e1db336299f0e2992df9a925458"
  end

  resource "httpx2" do
    url "https://files.pythonhosted.org/packages/11/98/fa05686ed01cbdae6f85d6bc92448f8c432821096a525763716713825c5a/httpx2-2.18.4.tar.gz"
    sha256 "7004a5b106745b48a99065df79d62b7718a5ae8808e50ed2dfc11b0609972e19"
  end

  resource "idna" do
    url "https://files.pythonhosted.org/packages/f4/93/83426e4c44739bb1a111a50d9bbb4a6153da9626b0a662a5abf646d95a02/idna-3.22.tar.gz"
    sha256 "136575f565152762663bf6bd8c7f11b78fc2e31c9b7bc2305c5a7bc61b7788ed"
  end

  resource "jiter" do
    url "https://files.pythonhosted.org/packages/9a/20/8c1f26cf52b727ffa85be9d914f43ddc99c9480a92730590e558968ce637/jiter-0.21.0.tar.gz"
    sha256 "7c16b3907517644790b72a5c1616096caf355a018ef4431273b15493ce0b1eb8"
  end

  resource "jsonschema" do
    url "https://files.pythonhosted.org/packages/b3/fc/e067678238fa451312d4c62bf6e6cf5ec56375422aee02f9cb5f909b3047/jsonschema-4.26.0.tar.gz"
    sha256 "0c26707e2efad8aa1bfc5b7ce170f3fccc2e4918ff85989ba9ffa9facb2be326"
  end

  resource "jsonschema-specifications" do
    url "https://files.pythonhosted.org/packages/19/74/a633ee74eb36c44aa6d1095e7cc5569bebf04342ee146178e2d36600708b/jsonschema_specifications-2025.9.1.tar.gz"
    sha256 "b540987f239e745613c7a9176f3edb72b832a4ac465cf02712288397832b5e8d"
  end

  resource "mcp" do
    url "https://files.pythonhosted.org/packages/b4/15/6cf6ac2bd3132052f1339f366a5684940083a291834ce973bd6cead7c083/mcp-2.4.1.tar.gz"
    sha256 "9617ceb4193b1f6600c38749a71a5ec707fbc1201f8ae5bff2d951252eb5030d"
  end

  resource "mcp-types" do
    url "https://files.pythonhosted.org/packages/7b/c6/7826eabde68c0a74093477d0f07d81b418ceaa49812a5e19d8745c017af9/mcp_types-2.4.1.tar.gz"
    sha256 "330e190ecf6bf41386cf101fd275545f68479887c2c44d622658d749b367295a"
  end

  resource "networkx" do
    url "https://files.pythonhosted.org/packages/dc/76/3af777226b63a5e64a6b36b1ec5855c14e2b94a37096d4760e595fc43511/networkx-3.7.tar.gz"
    sha256 "fd77a511bd90f39f3d016351345b52cf5319b813bdca01de3f755d3cca62e96a"
  end

  resource "numpy" do
    url "https://files.pythonhosted.org/packages/fd/66/434d5e79011b6858131da5fe68ec436187e4524c5448d8b070ecfa4b7088/numpy-2.6.0.tar.gz"
    sha256 "6fcc9ec1756182441386a98badcdda90f3f4146b80732bbb8dd0f46e2e5ac42f"
  end

  resource "openai" do
    url "https://files.pythonhosted.org/packages/b5/6e/ef3676470109552dd10d01c767ac68cb1cdcf8cef4c0ec08509b9920d43c/openai-3.76.1.tar.gz"
    sha256 "04d08c01d7ed55cee7adb92476b4832f17f153e361acd8c7beb7f719cde89201"
  end

  resource "opentelemetry-api" do
    url "https://files.pythonhosted.org/packages/ce/34/4c10355ecd42186c1b6585ec1bb8515e7ea2b62aa271664feb60f723e9e1/opentelemetry_api-1.46.2.tar.gz"
    sha256 "8d740299afccbd592fce4e3b37cb48f5f4719ed1ace5415b6e5db9654725ad16"
  end

  resource "pycparser" do
    url "https://files.pythonhosted.org/packages/cb/27/eeb9f307bf07060f3d9f9aa0fb8c15b01bdfded0a941e4b2719c7f94cacd/pycparser-3.12.tar.gz"
    sha256 "f03387877eab82ce01bbdfd0ba7252ee55a90b1c708d5129e2ce915475cf1db6"
  end

  resource "pydantic" do
    url "https://files.pythonhosted.org/packages/8e/25/3ec212432a6031b65f043eaca9c820ddf87c0d0aa330023e64f79fcb5db6/pydantic-2.14.4.tar.gz"
    sha256 "7c19f1d46f8accf55a4617a6116e1ade64840870f397b846a2c53fb9019414ba"
  end

  resource "pydantic-core" do
    url "https://files.pythonhosted.org/packages/fb/63/0ceb815a7762576027ce388544c573d440574f95afb1302a2496b96db548/pydantic_core-2.50.5.tar.gz"
    sha256 "1e740886083ff95530d694e6a3f09ed914bcf92a496d16acd307c6c3484fc36d"
  end

  resource "pyjwt" do
    url "https://files.pythonhosted.org/packages/43/ea/5194e52748b0da83d71e082d75496eaec6e58f419f5e184786ded517e6a9/pyjwt-2.15.1.tar.gz"
    sha256 "4f259e80cdfb6b3fc18a7de51fd1ef9ec79652f25019bae68975ca2468a34df8"
  end

  resource "python-multipart" do
    url "https://files.pythonhosted.org/packages/fa/17/7e96d50b03f937bdd5702269da3c680d4fcd483f29d7caa6a38696332743/python_multipart-0.0.37.tar.gz"
    sha256 "fb853e2f2e160cd6139a296c638bb656ab78c5fd37ae07b73e50801b7d936808"
  end

  resource "pyyaml" do
    url "https://files.pythonhosted.org/packages/e8/84/61687654a726c5a28b92f74c70745ee9bf769167e0222135399fe183abbe/pyyaml-6.0.5.tar.gz"
    sha256 "0a4ff1cc504d5eb9d6b29df2b701379809d9a98a6d30c09a0ae135feb9b3b5f4"
  end

  resource "rapidfuzz" do
    url "https://files.pythonhosted.org/packages/6a/17/033148c9d1e6564ddd13b942ede94ce389ec21c6034bfcdcc4589e6d3b81/rapidfuzz-4.0.1.tar.gz"
    sha256 "e8605966c19d216f498e28e8f52ff9f9446dfb2df75666869bf5a8140d50216a"
  end

  resource "referencing" do
    url "https://files.pythonhosted.org/packages/22/f5/df4e9027acead3ecc63e50fe1e36aca1523e1719559c499951bb4b53188f/referencing-0.37.0.tar.gz"
    sha256 "44aefc3142c5b842538163acb373e24cce6632bd54bdb01b21ad5863489f50d8"
  end

  resource "regex" do
    url "https://files.pythonhosted.org/packages/8a/28/dc7ff121ba8bd1735a0f812d084a2dc39fcb58c4b1b5ddb485b7c5b52a8a/regex-2026.12.32.tar.gz"
    sha256 "cfbc5e9c225da35b048d3db929e2ab554489b734e481310fe60df1b56b91ab86"
  end

  resource "requests" do
    url "https://files.pythonhosted.org/packages/ac/c3/e2a2b89f2d3e2179abd6d00ebd70bff6273f37fb3e0cc209f48b39d00cbf/requests-2.34.2.tar.gz"
    sha256 "f288924cae4e29463698d6d60bc6a4da69c89185ad1e0bcc4104f584e960b9ed"
  end

  resource "rpds-py" do
    url "https://files.pythonhosted.org/packages/df/04/a77c9b884034402146cfca306ee4d350f2d42551f21a4b8a31a51755f740/rpds_py-2026.12.2.tar.gz"
    sha256 "25ef24f80492d603a231817ccbbb31c89807cc871b4cc092f326eb16d2682f81"
  end

  resource "sniffio" do
    url "https://files.pythonhosted.org/packages/a2/87/a6771e1546d97e7e041b6ae58d80074f81b7d5121207425c964ddf5cfdbd/sniffio-1.3.1.tar.gz"
    sha256 "f4324edc670a0f49750a81b895f35c3adb843cca46f0530f79fc1babb23789dc"
  end

  resource "sse-starlette" do
    url "https://files.pythonhosted.org/packages/36/52/46ebdd901cbd91ff03a000a10ab632d2b97a57aff59c712e981f23f24ee8/sse_starlette-5.0.1.tar.gz"
    sha256 "78e5b6f2924cc1a2879421048b418fad44e67ed3a099f27154a2ba3628976990"
  end

  resource "starlette" do
    url "https://files.pythonhosted.org/packages/91/87/250059077b15ef8892c054aa12a5cf4c7dc9e546c5d91bc07ccfb04c6e56/starlette-1.11.2.tar.gz"
    sha256 "1b1fea89bb142be4c71d5f5570ad4f113a418c5909c5bb351a69a041a4cd89dc"
  end

  resource "tiktoken" do
    url "https://files.pythonhosted.org/packages/66/62/167a842aa0429d45f5e797354fd4343a96f6043d67d0513c675c7b8d36e6/tiktoken-0.14.0.tar.gz"
    sha256 "231dec90efcdccf1b565a1416107736f1e09b1a08fe736ef9d6363e626d03874"
  end

  # tree-sitter core: source build. Upstream publishes only cp313 (non-abi3)
  # wheels for this version, which would re-lock graphify to one CPython and break
  # on the next Homebrew Python bump. Building the (complete) sdist from source is
  # the only way to stay Python-version-independent. Small, portable C build.
  resource "tree-sitter" do
    url "https://files.pythonhosted.org/packages/66/7c/0350cfc47faadc0d3cf7d8237a4e34032b3014ddf4a12ded9933e1648b55/tree-sitter-0.25.2.tar.gz"
    sha256 "fe43c158555da46723b28b52e058ad444195afd1db3ca7720c59a254544e9c20"
  end

  # tree-sitter grammars: upstream-recommended abi3 wheels, selected per platform.
  # The maintainers ship and recommend wheels; the sdists are not meant for
  # standalone compilation (most omit the parser headers and/or external-scanner
  # source). abi3 => no CPython-version lock (no time bomb), and the nested
  # on_macos/on_linux + on_arm/on_intel selection covers macOS arm64/x86_64 and
  # Linux aarch64/x86_64. One uniform mechanism: version bumps only refresh hashes.
  resource "tree-sitter-bash" do
    version "0.25.1"
    livecheck do
      url "https://pypi.org/pypi/tree-sitter-bash/json"
      strategy :json do |json|
        json.dig("info", "version")
      end
    end

    on_macos do
      on_arm do
        url "https://files.pythonhosted.org/packages/23/bb/2d2cfbb1f89aaeb1ec892624f069d92d058d06bb66f16b9ec9fb5873ab60/tree_sitter_bash-0.25.1-cp310-abi3-macosx_11_0_arm64.whl"
        sha256 "f4a34a6504c7c5b2a9b8c5c4065531dea19ca2c35026e706cf2eeeebe2c92512"
      end
      on_intel do
        url "https://files.pythonhosted.org/packages/30/8e/37e7364d9c9c58da89e05c510671d8c45818afd7b31c6939ab72f8dc6c04/tree_sitter_bash-0.25.1-cp310-abi3-macosx_10_9_x86_64.whl"
        sha256 "0e6235f59e366d220dde7d830196bed597d01e853e44d8ccd1a82c5dd2500acf"
      end
    end
    on_linux do
      on_arm do
        url "https://files.pythonhosted.org/packages/25/f0/1bb25519be27460255d3899db677313cfa1e6306988fbf456a3d7e211bbb/tree_sitter_bash-0.25.1-cp310-abi3-manylinux2014_aarch64.manylinux_2_17_aarch64.manylinux_2_28_aarch64.whl"
        sha256 "e76c4cfb20b076552406782b7f8c2a3946835993df0a44df006de54b7030c7dc"
      end
      on_intel do
        url "https://files.pythonhosted.org/packages/d7/22/9f70bc3d3b942ab9fc0f89c1dc9e087519a3a94f64ae6b7377aae3a7a0f0/tree_sitter_bash-0.25.1-cp310-abi3-manylinux2014_x86_64.manylinux_2_17_x86_64.manylinux_2_28_x86_64.whl"
        sha256 "3f484c4bb8796cde7a87ca351e6116f09653edac0eb3c6d238566359dd28b117"
      end
    end
  end

  resource "tree-sitter-c" do
    version "0.24.2"
    livecheck do
      url "https://pypi.org/pypi/tree-sitter-c/json"
      strategy :json do |json|
        json.dig("info", "version")
      end
    end

    on_macos do
      on_arm do
        url "https://files.pythonhosted.org/packages/c1/1c/1140db75e7e375cda3c68792a33826c4fd40b5b98c3259d93c75f6c8368f/tree_sitter_c-0.24.2-cp310-abi3-macosx_11_0_arm64.whl"
        sha256 "97bc80a224d48215d4e6e6376bf30d114f4c317b8145ff1b02afe785d4ba7bdd"
      end
      on_intel do
        url "https://files.pythonhosted.org/packages/28/c1/26ed17730ec2c17bedc1b673349e5e0a466c578e3eb0327c3b73cf52bf97/tree_sitter_c-0.24.2-cp310-abi3-macosx_10_9_x86_64.whl"
        sha256 "4d4579a8b54f0a442f903d88d3304cab77cd5c2031d4015baa4f2f8e15d6dcb7"
      end
    end
    on_linux do
      on_arm do
        url "https://files.pythonhosted.org/packages/87/78/47dc570e7aee6b0a1ecc2520b30639cc2b06003154c9ab0672d86bf720d5/tree_sitter_c-0.24.2-cp310-abi3-manylinux2014_aarch64.manylinux_2_17_aarch64.manylinux_2_28_aarch64.whl"
        sha256 "c098bedcd5ac86ff93fa734d51d1dd86aed40fd5ed7d634c7af11380a0469969"
      end
      on_intel do
        url "https://files.pythonhosted.org/packages/e9/8c/0dfb88d726f8821d1c4c36042f092be974a800afd734307a595b8604190c/tree_sitter_c-0.24.2-cp310-abi3-manylinux1_x86_64.manylinux_2_28_x86_64.manylinux_2_5_x86_64.whl"
        sha256 "5041ef67eb68ce6bc8bb0b1f8ef3a5585ce523dae0c7eec109ab0627dd75aede"
      end
    end
  end

  resource "tree-sitter-c-sharp" do
    version "0.24.0"
    livecheck do
      url "https://pypi.org/pypi/tree-sitter-c-sharp/json"
      strategy :json do |json|
        json.dig("info", "version")
      end
    end

    on_macos do
      on_arm do
        url "https://files.pythonhosted.org/packages/b1/26/a095974945588c190e2499a2d136189bd12952443a819ee237eb38d2e4aa/tree_sitter_c_sharp-0.24.0-cp310-abi3-macosx_11_0_arm64.whl"
        sha256 "a3acd20d848f7fb2f142b0bfd594746105b273644faf294d10c9b77febdc5812"
      end
      on_intel do
        url "https://files.pythonhosted.org/packages/e2/e0/3721fd411b4ae1385c92feeaba9db2657fc4b275822e8b0435813a23acbd/tree_sitter_c_sharp-0.24.0-cp310-abi3-macosx_10_9_x86_64.whl"
        sha256 "16930aa75a8ac0eacc41c6bcd4c161401c1c36c11473b2d88c25f3abe5ed14dc"
      end
    end
    on_linux do
      on_arm do
        url "https://files.pythonhosted.org/packages/21/cd/994391594baf99d61d85c679f68a494e6d0294bd7c9af45df4b2d50d3e1a/tree_sitter_c_sharp-0.24.0-cp310-abi3-manylinux2014_aarch64.manylinux_2_17_aarch64.manylinux_2_28_aarch64.whl"
        sha256 "4a913c8d9a04049ebb481cea89b435370b8e442660791da8fb0bae6644211956"
      end
      on_intel do
        url "https://files.pythonhosted.org/packages/6f/36/765443d4efba5671281f8bf92b3afe9920e1e05b8178ca2a9d3663b715ed/tree_sitter_c_sharp-0.24.0-cp310-abi3-manylinux1_x86_64.manylinux_2_28_x86_64.manylinux_2_5_x86_64.whl"
        sha256 "5444b514a8f5fd13b3a9c475212609f426d07366acffa701c975a81600d4d945"
      end
    end
  end

  resource "tree-sitter-commonlisp" do
    version "0.4.1"
    livecheck do
      url "https://pypi.org/pypi/tree-sitter-commonlisp/json"
      strategy :json do |json|
        json.dig("info", "version")
      end
    end

    on_macos do
      on_arm do
        url "https://files.pythonhosted.org/packages/10/e8/d241bf4d543fb982d3eb39dbda68a42f960a236f802dd012766bf305e041/tree_sitter_commonlisp-0.4.1-cp38-abi3-macosx_11_0_arm64.whl"
        sha256 "378a5b3597c0bcd9d65b79b4dae664f4966ccf4fa72fab0f8f08e351d861596d"
      end
      on_intel do
        url "https://files.pythonhosted.org/packages/b5/24/7fda258e5aeb8665d7a5d0d6b94f262fb795f014c399f6ec51768b0bea23/tree_sitter_commonlisp-0.4.1-cp38-abi3-macosx_10_9_x86_64.whl"
        sha256 "011ad2788ad8517cc7e96220b5442d32f0b95f002be1ae6db0491e123b9f16d2"
      end
    end
    on_linux do
      on_arm do
        url "https://files.pythonhosted.org/packages/3f/ef/0446ee7d5ebc25f384de6fd3a9bb203ff9b701b82ee604967dc11d0c9552/tree_sitter_commonlisp-0.4.1-cp38-abi3-manylinux_2_17_aarch64.manylinux2014_aarch64.whl"
        sha256 "33ed313aa0d75172a84b816fad3d3d4aa803cc3bd672a3165c5a594e345c2c61"
      end
      on_intel do
        url "https://files.pythonhosted.org/packages/32/6f/6f42b794a2fa1d69dd34f9ce887839065a8b32405cd613733a6d2ef83da1/tree_sitter_commonlisp-0.4.1-cp38-abi3-manylinux_2_5_x86_64.manylinux1_x86_64.manylinux_2_17_x86_64.manylinux2014_x86_64.whl"
        sha256 "bd130f1866009e0b9000d0f11db061fbc0499a0b5b053e4d1f36b9b5cd1f2ef8"
      end
    end
  end

  resource "tree-sitter-cpp" do
    version "0.23.4"
    livecheck do
      url "https://pypi.org/pypi/tree-sitter-cpp/json"
      strategy :json do |json|
        json.dig("info", "version")
      end
    end

    on_macos do
      on_arm do
        url "https://files.pythonhosted.org/packages/12/1c/0337c016bdc00a77a3326d12f10ee836401dd28f27db6fd5b7734bfb21ed/tree_sitter_cpp-0.23.4-cp39-abi3-macosx_11_0_arm64.whl"
        sha256 "bc3c404d9f0cbd87951213a85440afbf4c31e718f8d907fa9ee12bea4b8d276f"
      end
      on_intel do
        url "https://files.pythonhosted.org/packages/b6/ac/11d56670f7b048362db872ca866fd00ba2002a322ab179f047b7c0fb2910/tree_sitter_cpp-0.23.4-cp39-abi3-macosx_10_9_x86_64.whl"
        sha256 "aacb1759f0efd9dbc25bd8ee88184a340483018869f75412d9c3bc32c039a520"
      end
    end
    on_linux do
      on_arm do
        url "https://files.pythonhosted.org/packages/b3/7b/dd38c049b10ed7fda118b903a1d28a8b55a36b98c30606ef90e8f374c6de/tree_sitter_cpp-0.23.4-cp39-abi3-manylinux_2_17_aarch64.manylinux2014_aarch64.whl"
        sha256 "ccc43ddf1279d5d5a4ef190373f4cb16522801bec4492bcd4754edf2aeba2b7b"
      end
      on_intel do
        url "https://files.pythonhosted.org/packages/6a/4d/23e390234d2acd351f5563b1079c515d7c1fe13ddb7392cee543be74dda3/tree_sitter_cpp-0.23.4-cp39-abi3-manylinux_2_17_x86_64.manylinux2014_x86_64.whl"
        sha256 "773d2cafc08bbc0f998687fa33f42f378c1a371cdb582870c4d13abb06092706"
      end
    end
  end

  resource "tree-sitter-elixir" do
    version "0.3.5"
    livecheck do
      url "https://pypi.org/pypi/tree-sitter-elixir/json"
      strategy :json do |json|
        json.dig("info", "version")
      end
    end

    on_macos do
      on_arm do
        url "https://files.pythonhosted.org/packages/7e/d7/f0ad3de0b359a8a1f694268855bb34134c88774fa2276cb33413163c0403/tree_sitter_elixir-0.3.5-cp39-abi3-macosx_11_0_arm64.whl"
        sha256 "015f537731af690cfa238b0fb76a8af4f0d1a2c54a38563f159926d2967ce650"
      end
      on_intel do
        url "https://files.pythonhosted.org/packages/2f/29/c2c2b028c49f3c08270dd01ee72a9e735d59c59499d0b7ed09f45157f6b8/tree_sitter_elixir-0.3.5-cp39-abi3-macosx_10_9_x86_64.whl"
        sha256 "514078a2f68d27da9a1e6b6e9601b8456faba6260ecfa252e898a848c4f8584d"
      end
    end
    on_linux do
      on_arm do
        url "https://files.pythonhosted.org/packages/3c/50/69ed38e335d1228f6eb1c12707269fefb349710aaf0b6d4a730ea88b95c2/tree_sitter_elixir-0.3.5-cp39-abi3-manylinux2014_aarch64.manylinux_2_17_aarch64.manylinux_2_28_aarch64.whl"
        sha256 "d1159057f914d4468fc53cb9d7e8369f8a7826e1d07765bb53fbf391e6058863"
      end
      on_intel do
        url "https://files.pythonhosted.org/packages/31/35/78c94e164542ad08098b83cb7e046261f3ab2edade96e29727dd209bfa35/tree_sitter_elixir-0.3.5-cp39-abi3-manylinux1_x86_64.manylinux_2_28_x86_64.manylinux_2_5_x86_64.whl"
        sha256 "ebfe3491a3d00ac50b12a3bfcabb1c564f3809ed8a095099fe87f49d6b3987e6"
      end
    end
  end

  resource "tree-sitter-fortran" do
    version "0.6.0"
    livecheck do
      url "https://pypi.org/pypi/tree-sitter-fortran/json"
      strategy :json do |json|
        json.dig("info", "version")
      end
    end

    on_macos do
      on_arm do
        url "https://files.pythonhosted.org/packages/b2/83/c93d2959030ff858f97a5cebedd1281341c6d69d240bb616c6fa7fb86538/tree_sitter_fortran-0.6.0-cp39-abi3-macosx_11_0_arm64.whl"
        sha256 "a0fe5929fd91d245aba5a3b414399a296fb9924942a549190cee226e5b1ec96c"
      end
      on_intel do
        url "https://files.pythonhosted.org/packages/be/c8/dcf0b1e49b6af4d31a4555748626b02b21f3c93f1725a9ecab9d11a44511/tree_sitter_fortran-0.6.0-cp39-abi3-macosx_10_9_x86_64.whl"
        sha256 "b6495c4c25cf68785ffd30e615b5481219415761ca66dde14a9577d03075714d"
      end
    end
    on_linux do
      on_arm do
        url "https://files.pythonhosted.org/packages/90/35/60be7b22889a5b59142c91b4067c709f18fcca745adcb4b570261d755570/tree_sitter_fortran-0.6.0-cp39-abi3-manylinux2014_aarch64.manylinux_2_17_aarch64.manylinux_2_28_aarch64.whl"
        sha256 "1fd7b179305db93ffe8435ee42f6895e76677744721707b3f2f328a92dd4f61e"
      end
      on_intel do
        url "https://files.pythonhosted.org/packages/57/86/0923f061e36f229d99660a8f53f8e3b57da459e08512c09e256de820c472/tree_sitter_fortran-0.6.0-cp39-abi3-manylinux2014_x86_64.manylinux_2_17_x86_64.manylinux_2_28_x86_64.whl"
        sha256 "ac4800b4abc1b25e6e7ab4a3f2eae274c5b19107beb18d3a473c0f67509c7486"
      end
    end
  end

  resource "tree-sitter-go" do
    version "0.25.0"
    livecheck do
      url "https://pypi.org/pypi/tree-sitter-go/json"
      strategy :json do |json|
        json.dig("info", "version")
      end
    end

    on_macos do
      on_arm do
        url "https://files.pythonhosted.org/packages/32/16/dd4cb124b35e99239ab3624225da07d4cb8da4d8564ed81d03fcb3a6ba9f/tree_sitter_go-0.25.0-cp310-abi3-macosx_11_0_arm64.whl"
        sha256 "503b81a2b4c31e302869a1de3a352ad0912ccab3df9ac9950197b0a9ceeabd8f"
      end
      on_intel do
        url "https://files.pythonhosted.org/packages/ca/aa/0984707acc2b9bb461fe4a41e7e0fc5b2b1e245c32820f0c83b3c602957c/tree_sitter_go-0.25.0-cp310-abi3-macosx_10_9_x86_64.whl"
        sha256 "b852993063a3429a443e7bd0aa376dd7dd329d595819fabf56ac4cf9d7257b54"
      end
    end
    on_linux do
      on_arm do
        url "https://files.pythonhosted.org/packages/26/21/d3d88a30ad007419b2c97b3baeeef7431407faf9f686195b6f1cad0aedf9/tree_sitter_go-0.25.0-cp310-abi3-manylinux2014_aarch64.manylinux_2_17_aarch64.manylinux_2_28_aarch64.whl"
        sha256 "148255aca2f54b90d48c48a9dbb4c7faad6cad310a980b2c5a5a9822057ed145"
      end
      on_intel do
        url "https://files.pythonhosted.org/packages/86/fb/b30d63a08044115d8b8bd196c6c2ab4325fb8db5757249a4ef0563966e2e/tree_sitter_go-0.25.0-cp310-abi3-manylinux1_x86_64.manylinux_2_28_x86_64.manylinux_2_5_x86_64.whl"
        sha256 "04b3b3cb4aff18e74e28d49b716c6f24cb71ddfdd66768987e26e4d0fa812f74"
      end
    end
  end

  resource "tree-sitter-groovy" do
    version "0.1.2"
    livecheck do
      url "https://pypi.org/pypi/tree-sitter-groovy/json"
      strategy :json do |json|
        json.dig("info", "version")
      end
    end

    on_macos do
      on_arm do
        url "https://files.pythonhosted.org/packages/26/17/a1fbf1fb2b13a3bdb1bc5d57cde77aaaa64f005eb25cacff50bf21148719/tree_sitter_groovy-0.1.2-cp39-abi3-macosx_11_0_arm64.whl"
        sha256 "db35a5bdceb826382c7f52d33db0b2075217473f698daf77eb8d4e557a161d51"
      end
      on_intel do
        url "https://files.pythonhosted.org/packages/ca/69/c911eea5fb8cdd042b81d050a86440fd9704a497e7e5d841efb88f8184bd/tree_sitter_groovy-0.1.2-cp39-abi3-macosx_10_9_x86_64.whl"
        sha256 "27adb7a4077511782dbd94a12f4635dfb52ccb88f734fe1569393e2d28b18bbd"
      end
    end
    on_linux do
      on_arm do
        url "https://files.pythonhosted.org/packages/7c/06/784b2c394605291c6a46405ac3152a76cced2ce1b11ee9702cc7a34db84d/tree_sitter_groovy-0.1.2-cp39-abi3-manylinux_2_17_aarch64.manylinux2014_aarch64.whl"
        sha256 "4cdb4c62284f19fbfdd4900e816c3e8604672de107e4e52a8e65b663f368b4cb"
      end
      on_intel do
        url "https://files.pythonhosted.org/packages/c6/b7/451ac5e158f2418fea7eb0744254dd27238359c070420d69d711aaf06356/tree_sitter_groovy-0.1.2-cp39-abi3-manylinux_2_5_x86_64.manylinux1_x86_64.manylinux_2_17_x86_64.manylinux2014_x86_64.whl"
        sha256 "9e938e9c2cd5fdb08fd1b28d7d621d15ea959a17a4bc0b77833e07a94fe7d263"
      end
    end
  end

  resource "tree-sitter-hcl" do
    version "2.0.0"
    livecheck do
      url "https://pypi.org/pypi/tree-sitter-hcl/json"
      strategy :json do |json|
        json.dig("info", "version")
      end
    end

    on_macos do
      on_arm do
        url "https://files.pythonhosted.org/packages/fc/23/9c4727b88185d428891ec7e4c14dd7ba6aadaa58e496e63eb12d0d44ed8c/tree_sitter_hcl-2.0.0-cp310-abi3-macosx_11_0_arm64.whl"
        sha256 "7dccea384d4733b912740c2cdd5e9fdb3ee1ac76b013a90a6735c9fe5bb6b39a"
      end
      on_intel do
        url "https://files.pythonhosted.org/packages/9d/1b/470aa6f6f7600dde24d3ee37ca291dd37f91b36beb3aba084dcd005fa23d/tree_sitter_hcl-2.0.0-cp310-abi3-macosx_10_9_x86_64.whl"
        sha256 "aafb000693b68f300537e9bd73e37098235c1ca187417f33f417b3fd51f301d5"
      end
    end
    on_linux do
      on_arm do
        url "https://files.pythonhosted.org/packages/46/c3/8f77db6a12f6bd1bbd9fd5da8751d854e52d5b6da9ba9547ef0d0a223e6a/tree_sitter_hcl-2.0.0-cp310-abi3-manylinux2014_aarch64.manylinux_2_17_aarch64.manylinux_2_28_aarch64.whl"
        sha256 "f4ba0053853218ef65ea3dca128ebe6f1a1e9485aed4d543470a30c8fd4eb917"
      end
      on_intel do
        url "https://files.pythonhosted.org/packages/81/37/b08e17888af5ae6dac04abe26eb5760d1a07b328a547435ed60dd9505b23/tree_sitter_hcl-2.0.0-cp310-abi3-manylinux2014_x86_64.manylinux_2_17_x86_64.manylinux_2_28_x86_64.whl"
        sha256 "7f2c9f747f6b8777142493e82ca0ea83547eea609a3237aa1f366cbd6aedc660"
      end
    end
  end

  resource "tree-sitter-java" do
    version "0.23.5"
    livecheck do
      url "https://pypi.org/pypi/tree-sitter-java/json"
      strategy :json do |json|
        json.dig("info", "version")
      end
    end

    on_macos do
      on_arm do
        url "https://files.pythonhosted.org/packages/57/ef/6406b444e2a93bc72a04e802f4107e9ecf04b8de4a5528830726d210599c/tree_sitter_java-0.23.5-cp39-abi3-macosx_11_0_arm64.whl"
        sha256 "24acd59c4720dedad80d548fe4237e43ef2b7a4e94c8549b0ca6e4c4d7bf6e69"
      end
      on_intel do
        url "https://files.pythonhosted.org/packages/67/21/b3399780b440e1567a11d384d0ebb1aea9b642d0d98becf30fa55c0e3a3b/tree_sitter_java-0.23.5-cp39-abi3-macosx_10_9_x86_64.whl"
        sha256 "355ce0308672d6f7013ec913dee4a0613666f4cda9044a7824240d17f38209df"
      end
    end
    on_linux do
      on_arm do
        url "https://files.pythonhosted.org/packages/4e/6c/74b1c150d4f69c291ab0b78d5dd1b59712559bbe7e7daf6d8466d483463f/tree_sitter_java-0.23.5-cp39-abi3-manylinux_2_17_aarch64.manylinux2014_aarch64.whl"
        sha256 "9401e7271f0b333df39fc8a8336a0caf1b891d9a2b89ddee99fae66b794fc5b7"
      end
      on_intel do
        url "https://files.pythonhosted.org/packages/29/09/e0d08f5c212062fd046db35c1015a2621c2631bc8b4aae5740d7adb276ad/tree_sitter_java-0.23.5-cp39-abi3-manylinux_2_5_x86_64.manylinux1_x86_64.manylinux_2_17_x86_64.manylinux2014_x86_64.whl"
        sha256 "370b204b9500b847f6d0c5ad584045831cee69e9a3e4d878535d39e4a7e4c4f1"
      end
    end
  end

  resource "tree-sitter-javascript" do
    version "0.25.0"
    livecheck do
      url "https://pypi.org/pypi/tree-sitter-javascript/json"
      strategy :json do |json|
        json.dig("info", "version")
      end
    end

    on_macos do
      on_arm do
        url "https://files.pythonhosted.org/packages/b1/8f/6b4b2bc90d8ab3955856ce852cc9d1e82c81d7ab9646385f0e75ffd5b5d3/tree_sitter_javascript-0.25.0-cp310-abi3-macosx_11_0_arm64.whl"
        sha256 "8264a996b8845cfce06965152a013b5d9cbb7d199bc3503e12b5682e62bb1de1"
      end
      on_intel do
        url "https://files.pythonhosted.org/packages/2c/df/5106ac250cd03661ebc3cc75da6b3d9f6800a3606393a0122eca58038104/tree_sitter_javascript-0.25.0-cp310-abi3-macosx_10_9_x86_64.whl"
        sha256 "b70f887fb269d6e58c349d683f59fa647140c410cfe2bee44a883b20ec92e3dc"
      end
    end
    on_linux do
      on_arm do
        url "https://files.pythonhosted.org/packages/96/c8/97da3af4796495e46421e9344738addb3602fa6426ea695be3fcbadbee37/tree_sitter_javascript-0.25.0-cp310-abi3-manylinux2014_aarch64.manylinux_2_17_aarch64.manylinux_2_28_aarch64.whl"
        sha256 "199d09985190852e0912da2b8d26c932159be314bc04952cf917ed0e4c633e6b"
      end
      on_intel do
        url "https://files.pythonhosted.org/packages/5f/c4/7da74ecdcd8a398f88bd003a87c65403b5fe0e958cdd43fbd5fd4a398fcf/tree_sitter_javascript-0.25.0-cp310-abi3-manylinux1_x86_64.manylinux_2_28_x86_64.manylinux_2_5_x86_64.whl"
        sha256 "9dc04ba91fc8583344e57c1f1ed5b2c97ecaaf47480011b92fbeab8dda96db75"
      end
    end
  end

  resource "tree-sitter-json" do
    version "0.24.8"
    livecheck do
      url "https://pypi.org/pypi/tree-sitter-json/json"
      strategy :json do |json|
        json.dig("info", "version")
      end
    end

    on_macos do
      on_arm do
        url "https://files.pythonhosted.org/packages/5c/31/102c15948d97b135611d6a995c97a3933c0e9745f25737723977f58e142c/tree_sitter_json-0.24.8-cp39-abi3-macosx_11_0_arm64.whl"
        sha256 "62b4c45b561db31436a81a3f037f71ec29049f4fc9bf5269b6ec3ebaaa35a1cd"
      end
      on_intel do
        url "https://files.pythonhosted.org/packages/42/41/84866232980fb3cf0cff46f5af2dbb9bfa3324b32614c6a9af3d08926b72/tree_sitter_json-0.24.8-cp39-abi3-macosx_10_9_x86_64.whl"
        sha256 "59ac06c6db1877d0e2076bce54a5fddcdd2fc38ca778905662e80fa9ffcea2ab"
      end
    end
    on_linux do
      on_arm do
        url "https://files.pythonhosted.org/packages/28/64/aa44ea2f3d2e76ec086ce83902eb26b2ed0a92d3fd5e2714c9cb007e90d1/tree_sitter_json-0.24.8-cp39-abi3-manylinux_2_17_aarch64.manylinux2014_aarch64.whl"
        sha256 "f8627f7d375fda9fc193ebee368c453f374f65c2f25c58b6fea4e6b49a7fccbc"
      end
      on_intel do
        url "https://files.pythonhosted.org/packages/77/08/10001992526670e0d6f24c571b179f0ece90e5e014a4b98a3ce076884f32/tree_sitter_json-0.24.8-cp39-abi3-manylinux_2_5_x86_64.manylinux1_x86_64.manylinux_2_17_x86_64.manylinux2014_x86_64.whl"
        sha256 "85cca779872f7278f3a74eb38533d34b9c4de4fd548615e3361fa64fe350ad0a"
      end
    end
  end

  resource "tree-sitter-julia" do
    version "0.23.1"
    livecheck do
      url "https://pypi.org/pypi/tree-sitter-julia/json"
      strategy :json do |json|
        json.dig("info", "version")
      end
    end

    on_macos do
      on_arm do
        url "https://files.pythonhosted.org/packages/ef/d6/7049e567a9d3be58449717e7af22424ee22afa43667e8e309ec0a3603fea/tree_sitter_julia-0.23.1-cp39-abi3-macosx_11_0_arm64.whl"
        sha256 "8197c8d9b0cb51421aa2832f3fb539504d7b514cbb1fc79130bb1445c0b4a457"
      end
      on_intel do
        url "https://files.pythonhosted.org/packages/75/31/4acc0236ea2abefc24a963e37ddd3fd097e4074dea86ae9227c4f98bb85a/tree_sitter_julia-0.23.1-cp39-abi3-macosx_10_9_x86_64.whl"
        sha256 "4bd4d8e76ab780a2de9af90cefada494cb174991d74993b6a243f28081e9432b"
      end
    end
    on_linux do
      on_arm do
        url "https://files.pythonhosted.org/packages/e9/a0/ec24b30029e736a0418124777c53b0723329d9cdc4be4cbf60f46dfc7ea6/tree_sitter_julia-0.23.1-cp39-abi3-manylinux_2_17_aarch64.manylinux2014_aarch64.whl"
        sha256 "7708a4a01831dd7cb7e6ee25146e654a0bf89077e85ffe8b5025b63a302af145"
      end
      on_intel do
        url "https://files.pythonhosted.org/packages/0b/4c/09534d31ab95c3da2284f538bb134bf6fe064770c0bf6fe4fb6f2b028d9e/tree_sitter_julia-0.23.1-cp39-abi3-manylinux_2_5_x86_64.manylinux1_x86_64.manylinux_2_17_x86_64.manylinux2014_x86_64.whl"
        sha256 "7d4f6ae938198fc0be9b6ea76313ade24fcdb89be01a791e0cc90c88fae5743d"
      end
    end
  end

  resource "tree-sitter-kotlin" do
    version "1.2.0"
    livecheck do
      url "https://pypi.org/pypi/tree-sitter-kotlin/json"
      strategy :json do |json|
        json.dig("info", "version")
      end
    end

    on_macos do
      on_arm do
        url "https://files.pythonhosted.org/packages/dd/51/57fcf266442c53ba96e7477941b8e6059798e5097d1f94487c973bf972b2/tree_sitter_kotlin-1.2.0-cp310-abi3-macosx_11_0_arm64.whl"
        sha256 "3de5f2f83ba35a053f39e3c4cf8cba6c4e92f63b3665cc1462a98da4553e52ca"
      end
      on_intel do
        url "https://files.pythonhosted.org/packages/d0/0b/f77168c3157f356bac94cabd09609fb85e6c9434f9c196dcc823f33ca217/tree_sitter_kotlin-1.2.0-cp310-abi3-macosx_10_9_x86_64.whl"
        sha256 "c32d2103c458a99708ed1989f8ef2dff5db17bc10d21e9e3de1cca405a1ac116"
      end
    end
    on_linux do
      on_arm do
        url "https://files.pythonhosted.org/packages/38/fd/c0cd80634cc0b2e99b3710b3c6e0ff7e9647b36674f13fc2118420cf765d/tree_sitter_kotlin-1.2.0-cp310-abi3-manylinux2014_aarch64.manylinux_2_17_aarch64.manylinux_2_28_aarch64.whl"
        sha256 "64089614acbc80f4079a0389110c163e47a7614b93cd279300075f399826d033"
      end
      on_intel do
        url "https://files.pythonhosted.org/packages/f5/2b/181ccd2cbfa1f1ec4adac9d56e16ff21393b3670a7ba5b6ff2b3ab5816e7/tree_sitter_kotlin-1.2.0-cp310-abi3-manylinux1_x86_64.manylinux_2_28_x86_64.manylinux_2_5_x86_64.whl"
        sha256 "56905a4f85e6146f14b218c3bba3a59b13ea2b62f54e3d3769016968b3172c5a"
      end
    end
  end

  resource "tree-sitter-lua" do
    version "0.5.0"
    livecheck do
      url "https://pypi.org/pypi/tree-sitter-lua/json"
      strategy :json do |json|
        json.dig("info", "version")
      end
    end

    on_macos do
      on_arm do
        url "https://files.pythonhosted.org/packages/de/0c/6bc3228d01419e8b5af664bf328d174b02a64736ffa23a335c778c8cda68/tree_sitter_lua-0.5.0-cp310-abi3-macosx_11_0_arm64.whl"
        sha256 "c14714ad395c4166566f3e4dd0cc0979411684cbcd23702e3c631c3e6eae84fd"
      end
      on_intel do
        url "https://files.pythonhosted.org/packages/b0/b2/d1ffd919692b217d257222cbfa1705268dfea073b91ffb81726da0e27fe8/tree_sitter_lua-0.5.0-cp310-abi3-macosx_10_9_x86_64.whl"
        sha256 "cc4f2eb734dc9223bf96c0eeffa78a9485db207d00841e27e52c8b036f2164f7"
      end
    end
    on_linux do
      on_arm do
        url "https://files.pythonhosted.org/packages/bf/7f/53bbfde347e5d9a34e0a9ed367d340dd876cf987c6ce8478c0597e1cf608/tree_sitter_lua-0.5.0-cp310-abi3-manylinux2014_aarch64.manylinux_2_17_aarch64.manylinux_2_28_aarch64.whl"
        sha256 "b02f057a997e618c5b1b03a5cef9dd6c2673043d396ca86edba372728f17ef53"
      end
      on_intel do
        url "https://files.pythonhosted.org/packages/45/2b/1edfd9bef9a1cc11047cd87ca9c60707b8425080cfc0498a7d3bc762d783/tree_sitter_lua-0.5.0-cp310-abi3-manylinux1_x86_64.manylinux_2_28_x86_64.manylinux_2_5_x86_64.whl"
        sha256 "5ec448c854fea32414a0449147d648bc5baddf7a0357008c4abe3269db35370a"
      end
    end
  end

  resource "tree-sitter-objc" do
    version "3.0.2"
    livecheck do
      url "https://pypi.org/pypi/tree-sitter-objc/json"
      strategy :json do |json|
        json.dig("info", "version")
      end
    end

    on_macos do
      on_arm do
        url "https://files.pythonhosted.org/packages/32/11/051f22252ee02ac3d0ca00ebcd99476da586b5d916390dc2f251e610ca7c/tree_sitter_objc-3.0.2-cp39-abi3-macosx_11_0_arm64.whl"
        sha256 "9fa8b1221d2651a51cf42e1551c0804e9f48707da70f41f3195910c599b5522b"
      end
      on_intel do
        url "https://files.pythonhosted.org/packages/f4/c9/39436200acd5db5c229845857eda011a102fd01d0fdb5fee82961842d558/tree_sitter_objc-3.0.2-cp39-abi3-macosx_10_9_x86_64.whl"
        sha256 "bd25b3c4ca99263c0898aa7a362a1b8d9bb642692ae9ddd357755586019b1544"
      end
    end
    on_linux do
      on_arm do
        url "https://files.pythonhosted.org/packages/bd/d8/fa3808fad119b0d4ba47453ad69c7520649ddc7d0716c087443c1aa4a03c/tree_sitter_objc-3.0.2-cp39-abi3-manylinux_2_17_aarch64.manylinux2014_aarch64.whl"
        sha256 "30b6f9cd49593bac50161a6de6e1b8d591b318d64b33b8bde5385faa05461084"
      end
      on_intel do
        url "https://files.pythonhosted.org/packages/60/cd/a153a4268b9b405a69ee3e427f19fc570a3c63d4b4d7766bee5a7ba28744/tree_sitter_objc-3.0.2-cp39-abi3-manylinux_2_5_x86_64.manylinux1_x86_64.manylinux_2_17_x86_64.manylinux2014_x86_64.whl"
        sha256 "e71282ac9c096a966bf2fa6a4ecdbea4bd037d3e01ea4aa9bbc64d9a4c0022f6"
      end
    end
  end

  resource "tree-sitter-ocaml" do
    version "0.26.0"
    livecheck do
      url "https://pypi.org/pypi/tree-sitter-ocaml/json"
      strategy :json do |json|
        json.dig("info", "version")
      end
    end

    on_macos do
      on_arm do
        url "https://files.pythonhosted.org/packages/6e/57/7ccdf4785fb2ebb8052eb9fcf46b7977ed7efb6e727cd7c6b4f92ffae93e/tree_sitter_ocaml-0.26.0-cp310-abi3-macosx_11_0_arm64.whl"
        sha256 "b680891bc13d1231ff93a02a3c6e8e43be95a239db9bb2517471cfd7d780b2ac"
      end
      on_intel do
        url "https://files.pythonhosted.org/packages/4d/af/43b9f7b6518dc706b17e88635a4442000d095a24f5275aeb20bf2b82163c/tree_sitter_ocaml-0.26.0-cp310-abi3-macosx_10_9_x86_64.whl"
        sha256 "fe9f2fa352bd74d008b8bf63c5293de2c07b7522f5fc4b9d564fbd572737abc2"
      end
    end
    on_linux do
      on_arm do
        url "https://files.pythonhosted.org/packages/c1/6e/14719208f923b0d7a970d6cf56b441c3831c7a39c12ca772e67422ccefcd/tree_sitter_ocaml-0.26.0-cp310-abi3-manylinux2014_aarch64.manylinux_2_17_aarch64.manylinux_2_28_aarch64.whl"
        sha256 "679d8077bafb6a1304154e5ce1dbbce1812d6c38f5984509131849d3b93deba3"
      end
      on_intel do
        url "https://files.pythonhosted.org/packages/2c/11/5c7fcc4743cad0c22948ec56c521ce685ef9a4556c8cefa064be61f2b208/tree_sitter_ocaml-0.26.0-cp310-abi3-manylinux2014_x86_64.manylinux_2_17_x86_64.manylinux_2_28_x86_64.whl"
        sha256 "cf83ceb4f85026246d0c1d2364c50f270e9e99e106831e6b9c92bb7ebec75514"
      end
    end
  end

  resource "tree-sitter-pascal" do
    version "0.11.0"
    livecheck do
      url "https://pypi.org/pypi/tree-sitter-pascal/json"
      strategy :json do |json|
        json.dig("info", "version")
      end
    end

    on_macos do
      on_arm do
        url "https://files.pythonhosted.org/packages/7e/1e/06f87ce971119b6a6c1682a0647cad9774463ae9c68faa8c016d8c10d30f/tree_sitter_pascal-0.11.0-cp38-abi3-macosx_11_0_arm64.whl"
        sha256 "ed50bb16a8469a54ae365f51dac046a3247e2efbab203269a8d737fa816b11a6"
      end
      on_intel do
        url "https://files.pythonhosted.org/packages/1e/36/8660f400b1c42714f345fc0afae295be2fafec51531d199b7c6e2387881e/tree_sitter_pascal-0.11.0-cp38-abi3-macosx_10_9_x86_64.whl"
        sha256 "bccb2d757c17820cdcfaa760bac1df4caa6278e1e2334d6956e0f9c31c6e8f4a"
      end
    end
    on_linux do
      on_arm do
        url "https://files.pythonhosted.org/packages/20/34/947ae7c72eac8363e3de08f2a1e2f992beeb6afb27daca939443438e4614/tree_sitter_pascal-0.11.0-cp38-abi3-manylinux2014_aarch64.manylinux_2_17_aarch64.manylinux_2_28_aarch64.whl"
        sha256 "543717086ae596aa1895c6151230e45f78ed20a69b9c1ab83a5d5950db068381"
      end
      on_intel do
        url "https://files.pythonhosted.org/packages/aa/81/9e21b0199e86078ca4763ab4bc68fa6e1a3e625e168dee9fdcf27455d09f/tree_sitter_pascal-0.11.0-cp38-abi3-manylinux1_x86_64.manylinux_2_28_x86_64.manylinux_2_5_x86_64.whl"
        sha256 "ab7557a05400f2841b18d000997453dadff09c2830bd48313cf4264bab018bbe"
      end
    end
  end

  resource "tree-sitter-php" do
    version "0.24.1"
    livecheck do
      url "https://pypi.org/pypi/tree-sitter-php/json"
      strategy :json do |json|
        json.dig("info", "version")
      end
    end

    on_macos do
      on_arm do
        url "https://files.pythonhosted.org/packages/ab/5e/b52f2599acb29f6899470f7137d3d491c752b88df3950fb7408aea57ddca/tree_sitter_php-0.24.1-cp310-abi3-macosx_11_0_arm64.whl"
        sha256 "29759c67d4c27a68c227ed82c0b7e4699617b1bd23757d50c081f81a12b4f80d"
      end
      on_intel do
        url "https://files.pythonhosted.org/packages/a4/c8/1a499038cb4036bea1d560ffbc807a6fb940261aa22296bd49a62ed8bcba/tree_sitter_php-0.24.1-cp310-abi3-macosx_10_9_x86_64.whl"
        sha256 "d56e2dcf025450f84a2cdbf4b18a09e6cb88b92e9e6858e63de3d4133ab2e43e"
      end
    end
    on_linux do
      on_arm do
        url "https://files.pythonhosted.org/packages/6b/58/ca290da45380bd6ba7c6b0b98cc5fc30325c32c7f14f0c93196a451b19c4/tree_sitter_php-0.24.1-cp310-abi3-manylinux2014_aarch64.manylinux_2_17_aarch64.manylinux_2_28_aarch64.whl"
        sha256 "94b89832ac09f078eed2acd88598838bc51012224cbcebb916dbb6a37e74357e"
      end
      on_intel do
        url "https://files.pythonhosted.org/packages/9a/c6/fd863a7a779d0ab67688939eba0e08bff7b1ffe731288d3d3610df21217b/tree_sitter_php-0.24.1-cp310-abi3-manylinux2014_x86_64.manylinux_2_17_x86_64.manylinux_2_28_x86_64.whl"
        sha256 "7a1404a30f2972498ace040b0029738b8dac45d0a12932ccb8b605eb94bafbe4"
      end
    end
  end

  resource "tree-sitter-powershell" do
    version "0.26.4"
    livecheck do
      url "https://pypi.org/pypi/tree-sitter-powershell/json"
      strategy :json do |json|
        json.dig("info", "version")
      end
    end

    on_macos do
      on_arm do
        url "https://files.pythonhosted.org/packages/7f/53/486a2495d336d4f67031d759590223e4121fcc7da79afe989f29a1157c2f/tree_sitter_powershell-0.26.4-cp310-abi3-macosx_11_0_arm64.whl"
        sha256 "b5dde429c9de55b75906e240d6db1cf85417e2fc0a56d7b321810c2cd4cf3f98"
      end
      on_intel do
        url "https://files.pythonhosted.org/packages/34/c9/7871fad7f9e01f4ece4f30260e4fba25da0608cf4ad14e02ca103f2c1a67/tree_sitter_powershell-0.26.4-cp310-abi3-macosx_10_9_x86_64.whl"
        sha256 "0bf8beac7ed4501d1c52456f8ae9728ab2a5a079325548b06b1bc9746655524e"
      end
    end
    on_linux do
      on_arm do
        url "https://files.pythonhosted.org/packages/03/bd/9701b14ea2f1d26e299ff1108df99c34cecf1d221f04de9076db24590dec/tree_sitter_powershell-0.26.4-cp310-abi3-manylinux2014_aarch64.manylinux_2_17_aarch64.manylinux_2_28_aarch64.whl"
        sha256 "c0989b221ce6cc1dfe3bc9993d3ca1ee96f3ca62173423b9a332a61c5afa3c12"
      end
      on_intel do
        url "https://files.pythonhosted.org/packages/de/ff/5bba5fef4b3808ade114512ebf44e0c192050cc825cdcf42fa2043e5abd0/tree_sitter_powershell-0.26.4-cp310-abi3-manylinux1_x86_64.manylinux_2_28_x86_64.manylinux_2_5_x86_64.whl"
        sha256 "56508e4ac7aad1e3b26f2ef96b8d2b60b149c4efa0c23742e91e809a11db73ee"
      end
    end
  end

  resource "tree-sitter-python" do
    version "0.25.0"
    livecheck do
      url "https://pypi.org/pypi/tree-sitter-python/json"
      strategy :json do |json|
        json.dig("info", "version")
      end
    end

    on_macos do
      on_arm do
        url "https://files.pythonhosted.org/packages/e6/1d/60d8c2a0cc63d6ec4ba4e99ce61b802d2e39ef9db799bdf2a8f932a6cd4b/tree_sitter_python-0.25.0-cp310-abi3-macosx_11_0_arm64.whl"
        sha256 "480c21dbd995b7fe44813e741d71fed10ba695e7caab627fb034e3828469d762"
      end
      on_intel do
        url "https://files.pythonhosted.org/packages/cf/64/a4e503c78a4eb3ac46d8e72a29c1b1237fa85238d8e972b063e0751f5a94/tree_sitter_python-0.25.0-cp310-abi3-macosx_10_9_x86_64.whl"
        sha256 "14a79a47ddef72f987d5a2c122d148a812169d7484ff5c75a3db9609d419f361"
      end
    end
    on_linux do
      on_arm do
        url "https://files.pythonhosted.org/packages/40/bd/bf4787f57e6b2860f3f1c8c62f045b39fb32d6bac4b53d7a9e66de968440/tree_sitter_python-0.25.0-cp310-abi3-manylinux2014_aarch64.manylinux_2_17_aarch64.manylinux_2_28_aarch64.whl"
        sha256 "be71650ca2b93b6e9649e5d65c6811aad87a7614c8c1003246b303f6b150f61b"
      end
      on_intel do
        url "https://files.pythonhosted.org/packages/aa/cb/d9b0b67d037922d60cbe0359e0c86457c2da721bc714381a63e2c8e35eba/tree_sitter_python-0.25.0-cp310-abi3-manylinux1_x86_64.manylinux_2_28_x86_64.manylinux_2_5_x86_64.whl"
        sha256 "86f118e5eecad616ecdb81d171a36dde9bef5a0b21ed71ea9c3e390813c3baf5"
      end
    end
  end

  resource "tree-sitter-ruby" do
    version "0.23.1"
    livecheck do
      url "https://pypi.org/pypi/tree-sitter-ruby/json"
      strategy :json do |json|
        json.dig("info", "version")
      end
    end

    on_macos do
      on_arm do
        url "https://files.pythonhosted.org/packages/e7/38/c41ecf7692b8ecccd26861d3293a88150a4a52fc081abe60f837030d7315/tree_sitter_ruby-0.23.1-cp39-abi3-macosx_11_0_arm64.whl"
        sha256 "aa4ee7433bd42fac22e2dad4a3c0f332292ecf482e610316828c711a0bb7f794"
      end
      on_intel do
        url "https://files.pythonhosted.org/packages/23/2e/2717b9451c712b60f833827a696baf29d8e50a0f7dccbf22a8d7006cc19e/tree_sitter_ruby-0.23.1-cp39-abi3-macosx_10_9_x86_64.whl"
        sha256 "39f391322d2210843f07081182dbf00f8f69cfbfa4687b9575cac6d324bae443"
      end
    end
    on_linux do
      on_arm do
        url "https://files.pythonhosted.org/packages/d8/01/14ef2d5107e6f42b64a400c3bbc3dd3b8fd24c3cef5306004ae03668f231/tree_sitter_ruby-0.23.1-cp39-abi3-manylinux_2_17_aarch64.manylinux2014_aarch64.whl"
        sha256 "62b36813a56006b7569db7868f6b762caa3f4e419bd0f8cf9ccbb4abb1b6254c"
      end
      on_intel do
        url "https://files.pythonhosted.org/packages/23/dd/1171b5dd25da10f768732a20fb62d2e3ae66e3b42329351f2ce5bf723abb/tree_sitter_ruby-0.23.1-cp39-abi3-manylinux_2_17_x86_64.manylinux2014_x86_64.whl"
        sha256 "f7bcd93972b4ca2803856d4fe0fbd04123ff29c4592bbb9f12a27528bd252341"
      end
    end
  end

  resource "tree-sitter-rust" do
    version "0.24.2"
    livecheck do
      url "https://pypi.org/pypi/tree-sitter-rust/json"
      strategy :json do |json|
        json.dig("info", "version")
      end
    end

    on_macos do
      on_arm do
        url "https://files.pythonhosted.org/packages/78/2a/cf39f881a545360b5a86bb1accba1f4acc713daab01fb9edd35b6e84f473/tree_sitter_rust-0.24.2-cp39-abi3-macosx_11_0_arm64.whl"
        sha256 "01a46622735498493f29f3e628a90de95c96a07bfbeb88996243eb986b1cee36"
      end
      on_intel do
        url "https://files.pythonhosted.org/packages/d0/24/2b2d33af5e27c84a4fde4e8cd2594bb4ab1e1cf48756a9f40dadc84956cc/tree_sitter_rust-0.24.2-cp39-abi3-macosx_10_9_x86_64.whl"
        sha256 "3620cfd12340efa43082d45df76349ff511893a9c361da2f8d6d51e307020a59"
      end
    end
    on_linux do
      on_arm do
        url "https://files.pythonhosted.org/packages/b5/f6/a5a146df5c0a5daea3ffcd5d7245775fe7f084357770d5a313dd6245ae78/tree_sitter_rust-0.24.2-cp39-abi3-manylinux2014_aarch64.manylinux_2_17_aarch64.manylinux_2_28_aarch64.whl"
        sha256 "9d76d1208c3638b871236090759dfc13d478921320653a6c9da5336e7c58f65a"
      end
      on_intel do
        url "https://files.pythonhosted.org/packages/ca/45/a051bbd3045a61182dde25b93ae9a33d2677c935b16952283e12eaf46051/tree_sitter_rust-0.24.2-cp39-abi3-manylinux1_x86_64.manylinux_2_28_x86_64.manylinux_2_5_x86_64.whl"
        sha256 "e033c5a93b57c88e0a835880de39fc802909ff69f57aaff6000211c196ea5190"
      end
    end
  end

  resource "tree-sitter-scala" do
    version "0.26.15"
    livecheck do
      url "https://pypi.org/pypi/tree-sitter-scala/json"
      strategy :json do |json|
        json.dig("info", "version")
      end
    end

    on_macos do
      on_arm do
        url "https://files.pythonhosted.org/packages/18/0d/48a6a7f3f2f8b3eb98d6211ae03e1ff8ffc82aeb97e6295639ec08b94cfa/tree_sitter_scala-0.26.15-cp39-abi3-macosx_11_0_arm64.whl"
        sha256 "3bc7d02093152de79d4dddabc9c962c7e2708a177d922eee07c094c326e66664"
      end
      on_intel do
        url "https://files.pythonhosted.org/packages/52/e6/feeade88cbe340d23f3a3f0bf63e08c59dbf6edad9a3ea39a50b5452f648/tree_sitter_scala-0.26.15-cp39-abi3-macosx_10_9_x86_64.whl"
        sha256 "1fe5e4d1c026ab1e1d32009ae0d3d0fb292bed660f145eea3c956af4c9e9faf9"
      end
    end
    on_linux do
      on_arm do
        url "https://files.pythonhosted.org/packages/c5/49/e73733c517396730bc8fa2aa5537d057c217fee31579765e16db946396c7/tree_sitter_scala-0.26.15-cp39-abi3-manylinux2014_aarch64.manylinux_2_17_aarch64.manylinux_2_28_aarch64.whl"
        sha256 "9c38186fb389e49ea32cfd29fa21bd3adc4a70187e884e7ac523a72d6e467160"
      end
      on_intel do
        url "https://files.pythonhosted.org/packages/0c/ec/c82730a05ac025a54088f038e808036fa853c3ae2585670d3f2b029ab57d/tree_sitter_scala-0.26.15-cp39-abi3-manylinux2014_x86_64.manylinux_2_17_x86_64.manylinux_2_28_x86_64.whl"
        sha256 "ec8abf2870550c1358a40aa5e7b31eca3e86fed378790dd5871be0606b06083f"
      end
    end
  end

  resource "tree-sitter-solidity" do
    version "1.2.13"
    livecheck do
      url "https://pypi.org/pypi/tree-sitter-solidity/json"
      strategy :json do |json|
        json.dig("info", "version")
      end
    end

    on_macos do
      on_arm do
        url "https://files.pythonhosted.org/packages/20/35/a8a5443d95333984914ef51c661bd85b20fee2374b0b866243d25bbc0efe/tree_sitter_solidity-1.2.13-cp38-abi3-macosx_11_0_arm64.whl"
        sha256 "703fa18a90289e20cec25ddfc0fc574440e86781e3c5d26c99acb757a6acb109"
      end
      on_intel do
        url "https://files.pythonhosted.org/packages/7c/cf/9387cd5cda028790dada6f999625e19489d7d76e8e92999403421ad7b1ce/tree_sitter_solidity-1.2.13-cp38-abi3-macosx_10_9_x86_64.whl"
        sha256 "a662d040cbe9d1a9f1083eb2be461c60748b7c90782de1f7505bf6494a1d5c05"
      end
    end
    on_linux do
      on_arm do
        url "https://files.pythonhosted.org/packages/2d/c7/c329e23b3b93c3d55d887e0320794ea42681770704987468060964608cfb/tree_sitter_solidity-1.2.13-cp38-abi3-manylinux_2_17_aarch64.manylinux2014_aarch64.whl"
        sha256 "3fd017ffcdcf38422175176d1b3623a3499025c6c7c896b2502c0bd55bd2b36d"
      end
      on_intel do
        url "https://files.pythonhosted.org/packages/de/81/685a3c5dec31ba2c38615da84b74bc8973a77a0989091c5e2efaa7f5e4e8/tree_sitter_solidity-1.2.13-cp38-abi3-manylinux_2_5_x86_64.manylinux1_x86_64.manylinux_2_17_x86_64.manylinux2014_x86_64.whl"
        sha256 "490a11968c79a17f9b01156d2d655f3e602ff8de9256b026cf1deb6213d34c78"
      end
    end
  end

  resource "tree-sitter-sql" do
    version "0.3.13"
    livecheck do
      url "https://pypi.org/pypi/tree-sitter-sql/json"
      strategy :json do |json|
        json.dig("info", "version")
      end
    end

    on_macos do
      on_arm do
        url "https://files.pythonhosted.org/packages/6c/94/6457c360ad33dde3800ee3728588ee2fd18688ec24cae64f00233687a751/tree_sitter_sql-0.3.13-cp310-abi3-macosx_11_0_arm64.whl"
        sha256 "37261808e55a88457c02fe4844ed87d20cd9ba18c997244538a3c5cd3e508408"
      end
      on_intel do
        url "https://files.pythonhosted.org/packages/03/43/ad594d4b57bcd103c00ca57b2d3fffb235f538270ce412d233804d7a8374/tree_sitter_sql-0.3.13-cp310-abi3-macosx_10_9_x86_64.whl"
        sha256 "37f526282e06abefc395dd4e3d4dee3c3ae9a5a71abdf8c0b6a0c3949b4f58e8"
      end
    end
    on_linux do
      on_arm do
        url "https://files.pythonhosted.org/packages/3f/31/ff23443c92ab3c3137227b1305a770903331a85b007230ccd7d15c422738/tree_sitter_sql-0.3.13-cp310-abi3-manylinux2014_aarch64.manylinux_2_17_aarch64.manylinux_2_28_aarch64.whl"
        sha256 "4ea67aed3f04534421aac7e3a414649088fe0a1ff65283e81cbb5cf22ddb01c0"
      end
      on_intel do
        url "https://files.pythonhosted.org/packages/ed/ff/c8650b1d47d8ffeed7750938cd85cd1c85cb4d0213790bf6a8f9d49837f3/tree_sitter_sql-0.3.13-cp310-abi3-manylinux2014_x86_64.manylinux_2_17_x86_64.manylinux_2_28_x86_64.whl"
        sha256 "86569da8c728a73859b41477eff2dbdc2a2c31da77a1eda9328b27d3c2dbd7ce"
      end
    end
  end

  resource "tree-sitter-swift" do
    version "0.7.6"
    livecheck do
      url "https://pypi.org/pypi/tree-sitter-swift/json"
      strategy :json do |json|
        json.dig("info", "version")
      end
    end

    on_macos do
      on_arm do
        url "https://files.pythonhosted.org/packages/8b/09/e0be5f183e2f600d8e2ac9c21ac34fa88f60af61aff8fd98fd15efae2d12/tree_sitter_swift-0.7.6-cp38-abi3-macosx_11_0_arm64.whl"
        sha256 "8608093accd119d2ea6be569fe2cb10c342dfc2f68baddabfb6889b0ea93866d"
      end
      on_intel do
        url "https://files.pythonhosted.org/packages/c1/d8/ed7d4a2f396d8bd7477f22c6af24623ef3c94029337b1745e5548ac3df10/tree_sitter_swift-0.7.6-cp38-abi3-macosx_10_9_x86_64.whl"
        sha256 "94603803f83c0f1b2189b6d0066fed3f11759068ac6ce4c75acc335468f2919e"
      end
    end
    on_linux do
      on_arm do
        url "https://files.pythonhosted.org/packages/d8/71/2c16fbe8f81f0c7a01feccd8e048dc3013d197d21d1f911ed0b57839fca3/tree_sitter_swift-0.7.6-cp38-abi3-manylinux2014_aarch64.manylinux_2_17_aarch64.manylinux_2_28_aarch64.whl"
        sha256 "5353f700b40600a79f3f6b51a8e1493d51ecaaf38bdfac939ecba169c687142c"
      end
      on_intel do
        url "https://files.pythonhosted.org/packages/17/5b/6593e3ec24882a1211465c2a83c9455d434e471db7ee5bd53ffcf4abc98a/tree_sitter_swift-0.7.6-cp38-abi3-manylinux1_x86_64.manylinux_2_28_x86_64.manylinux_2_5_x86_64.whl"
        sha256 "3bbfd50fcb0959a34a20b15eded8312a0d8d66c337bc3cac90fbff3ed99492da"
      end
    end
  end

  resource "tree-sitter-typescript" do
    version "0.23.2"
    livecheck do
      url "https://pypi.org/pypi/tree-sitter-typescript/json"
      strategy :json do |json|
        json.dig("info", "version")
      end
    end

    on_macos do
      on_arm do
        url "https://files.pythonhosted.org/packages/8f/2f/1f36fda564518d84593f2740d5905ac127d590baf5c5753cef2a88a89c15/tree_sitter_typescript-0.23.2-cp39-abi3-macosx_11_0_arm64.whl"
        sha256 "c7cc1b0ff5d91bac863b0e38b1578d5505e718156c9db577c8baea2557f66de8"
      end
      on_intel do
        url "https://files.pythonhosted.org/packages/28/95/4c00680866280e008e81dd621fd4d3f54aa3dad1b76b857a19da1b2cc426/tree_sitter_typescript-0.23.2-cp39-abi3-macosx_10_9_x86_64.whl"
        sha256 "3cd752d70d8e5371fdac6a9a4df9d8924b63b6998d268586f7d374c9fba2a478"
      end
    end
    on_linux do
      on_arm do
        url "https://files.pythonhosted.org/packages/96/2d/975c2dad292aa9994f982eb0b69cc6fda0223e4b6c4ea714550477d8ec3a/tree_sitter_typescript-0.23.2-cp39-abi3-manylinux_2_17_aarch64.manylinux2014_aarch64.whl"
        sha256 "4b1eed5b0b3a8134e86126b00b743d667ec27c63fc9de1b7bb23168803879e31"
      end
      on_intel do
        url "https://files.pythonhosted.org/packages/49/d1/a71c36da6e2b8a4ed5e2970819b86ef13ba77ac40d9e333cb17df6a2c5db/tree_sitter_typescript-0.23.2-cp39-abi3-manylinux_2_5_x86_64.manylinux1_x86_64.manylinux_2_17_x86_64.manylinux2014_x86_64.whl"
        sha256 "e96d36b85bcacdeb8ff5c2618d75593ef12ebaf1b4eace3477e2bdb2abb1752c"
      end
    end
  end

  resource "tree-sitter-vb-dotnet" do
    version "0.3.0"
    livecheck do
      url "https://pypi.org/pypi/tree-sitter-vb-dotnet/json"
      strategy :json do |json|
        json.dig("info", "version")
      end
    end

    on_macos do
      on_arm do
        url "https://files.pythonhosted.org/packages/68/22/d209d8bce9148d50e17190b8c3fb7909fa51d65ed41a83efb7d99f4aa180/tree_sitter_vb_dotnet-0.3.0-cp310-abi3-macosx_11_0_arm64.whl"
        sha256 "ad7dcf05170b429a07f05f78a2f0f5d3d46fc6174b8a7c90eec7cbfb980fca76"
      end
      on_intel do
        # no wheel published for this platform; build the (complete) sdist from source
        url "https://files.pythonhosted.org/packages/04/a1/95f99d291163cab128f86e6303268f50c37856bcf7dc361435f752549a48/tree_sitter_vb_dotnet-0.3.0.tar.gz"
        sha256 "6e7178a8cf7c34b8ba07aa3914bef5475f4eafd348cdd393ff3ebfc7cb41ae61"
      end
    end
    on_linux do
      on_arm do
        # no wheel published for this platform; build the (complete) sdist from source
        url "https://files.pythonhosted.org/packages/04/a1/95f99d291163cab128f86e6303268f50c37856bcf7dc361435f752549a48/tree_sitter_vb_dotnet-0.3.0.tar.gz"
        sha256 "6e7178a8cf7c34b8ba07aa3914bef5475f4eafd348cdd393ff3ebfc7cb41ae61"
      end
      on_intel do
        url "https://files.pythonhosted.org/packages/cd/69/d089c1f8e12ce743d41546650ca9a479bf99ea0eb74652ccd8939b198a4b/tree_sitter_vb_dotnet-0.3.0-cp310-abi3-manylinux_2_5_x86_64.manylinux1_x86_64.manylinux_2_17_x86_64.manylinux2014_x86_64.whl"
        sha256 "7d2a2c6670c9f5917b3606e8a44045d1b508fc3258ede9f31a9b3a75f704dc99"
      end
    end
  end

  resource "tree-sitter-verilog" do
    version "1.0.3"
    livecheck do
      url "https://pypi.org/pypi/tree-sitter-verilog/json"
      strategy :json do |json|
        json.dig("info", "version")
      end
    end

    on_macos do
      on_arm do
        url "https://files.pythonhosted.org/packages/b5/bb/865ef41dafc4e94513f0f186360a840104d0ec6fde3d60d9b432a36dfb02/tree_sitter_verilog-1.0.3-cp39-abi3-macosx_11_0_arm64.whl"
        sha256 "5b9d70d86cf6913abc08766b6180e285d72848c7491a3f3f8e7bb8d8c440049d"
      end
      on_intel do
        url "https://files.pythonhosted.org/packages/8d/e4/fddf086af55a425bbda76f1fa52b3daf3140af15542ab6d1fab821c41ad7/tree_sitter_verilog-1.0.3-cp39-abi3-macosx_10_9_x86_64.whl"
        sha256 "ee20fe0e21c93bf1a10e20c13cbca959eb3c9693194afb90b0567758cbf1744e"
      end
    end
    on_linux do
      on_arm do
        url "https://files.pythonhosted.org/packages/38/3e/b59fe590400af935d42c81cd03d3e9669a9e3a4c305a89e8e491b46a9a0f/tree_sitter_verilog-1.0.3-cp39-abi3-manylinux_2_17_aarch64.manylinux2014_aarch64.whl"
        sha256 "7d617dff782a8bf56fabac8d1e782ee4ca9ebe2977682eb02d1596ff7ef89958"
      end
      on_intel do
        url "https://files.pythonhosted.org/packages/2a/c1/8782535dbb6ea1f3556eb2bc473f5f131339739278775171fc42b0a57536/tree_sitter_verilog-1.0.3-cp39-abi3-manylinux_2_5_x86_64.manylinux1_x86_64.manylinux_2_17_x86_64.manylinux2014_x86_64.whl"
        sha256 "747dd7d4bc95fb389bc37225f82d16f0c40549856e9a244be3ff9d7bfe62b730"
      end
    end
  end

  resource "tree-sitter-zig" do
    version "1.1.2"
    livecheck do
      url "https://pypi.org/pypi/tree-sitter-zig/json"
      strategy :json do |json|
        json.dig("info", "version")
      end
    end

    on_macos do
      on_arm do
        url "https://files.pythonhosted.org/packages/5a/78/93d32fea98b3b031bc0fbec44e27f2b8cc1a1a8ff5a99dfb1a8f85b11d43/tree_sitter_zig-1.1.2-cp39-abi3-macosx_11_0_arm64.whl"
        sha256 "daa2cdd7c1a2d278f2a917c85993adb6e84d37778bfc350ee9e342872e7f8be2"
      end
      on_intel do
        url "https://files.pythonhosted.org/packages/b3/c6/db41d3f6c7c0174db56d9122a2a4d8b345c377ca87268e76557b2879675e/tree_sitter_zig-1.1.2-cp39-abi3-macosx_10_9_x86_64.whl"
        sha256 "e7542354a5edba377b5692b2add4f346501306d455e192974b7e76bf1a61a282"
      end
    end
    on_linux do
      on_arm do
        url "https://files.pythonhosted.org/packages/40/45/ef5afd6b79bd58731dae2cf61ff7960dd616737397db4d2e926457ff24b7/tree_sitter_zig-1.1.2-cp39-abi3-manylinux_2_17_aarch64.manylinux2014_aarch64.whl"
        sha256 "1962e95067ac5ee784daddd573f828ef32f15e9c871967df6833d3d389113eae"
      end
      on_intel do
        url "https://files.pythonhosted.org/packages/78/02/275523eb05108d83e154f52c7255763bac8b588ae14163563e19479322a7/tree_sitter_zig-1.1.2-cp39-abi3-manylinux_2_5_x86_64.manylinux1_x86_64.manylinux_2_17_x86_64.manylinux2014_x86_64.whl"
        sha256 "e924509dcac5a6054da357e3d6bcf37ea82984ee1d2a376569753d32f61ea8bb"
      end
    end
  end

  resource "truststore" do
    url "https://files.pythonhosted.org/packages/ee/9f/c5201d42a484c061e528825fc8e2d565f5abd50a4ced6fb7d29c4ec99b2b/truststore-0.10.5.tar.gz"
    sha256 "30d36967ccaded5cbb38d602c433f53600036c79d502f4533a49b60a03bbefcd"
  end

  resource "typing-extensions" do
    url "https://files.pythonhosted.org/packages/f6/cc/6253133b5bb138fc3306cebfbda2c520f545d36b5be2c7255cc528bb45d6/typing_extensions-4.16.0.tar.gz"
    sha256 "dc983d19a509c94dba722ee6abd33940f7c05a89e243c47e907eb4db6f1a43e5"
  end

  resource "typing-inspection" do
    url "https://files.pythonhosted.org/packages/ff/50/0195198eb1d75bab716bb0a813abea4cc394bfa17a92a189f021a34859af/typing_inspection-0.4.5.tar.gz"
    sha256 "7f16c411e7930dc79596d42ab44672a3fe5f60eb34b781a1647e7872363120c7"
  end

  resource "urllib3" do
    url "https://files.pythonhosted.org/packages/d4/a4/bbf89623456fed491a6620fb1983795ae40d3bdd29baa3816895f4047240/urllib3-2.8.1.tar.gz"
    sha256 "e7d3300530d62cdca7358781619e2d9ec169098e948ec0a2c5bef45b652f6b95"
  end

  resource "uvicorn" do
    url "https://files.pythonhosted.org/packages/2c/8f/89bff6f7703a2663a234374ee3ae9ec6b99815cb4cfbec2b9f78f781b749/uvicorn-0.58.0.tar.gz"
    sha256 "fa388b2da85283ab6fe2d656cff2c5e067c510b10db907ef71b5903deca4c62f"
  end

  def install
    # Isolated venv: no system-site-packages. Every runtime dependency is
    # vendored as a resource, and pip's build isolation supplies the build
    # backends (setuptools/maturin/etc.), so the leak isn't needed and removing
    # it keeps graphify from importing unrelated Homebrew-installed packages.
    venv = virtualenv_create(libexec, "python3.14", system_site_packages: false)

    # cryptography's Rust (openssl-sys) build links against Homebrew openssl@3;
    # point it there explicitly and forbid the vendored-OpenSSL fallback.
    ENV["OPENSSL_DIR"] = formula_opt_prefix("openssl@3")
    ENV["OPENSSL_NO_VENDOR"] = "1"

    # Source resources (sdists) are compiled from source by virtualenv's pip_install.
    # The wheel-vendored grammars can't go through pip_install (its std_pip_args force
    # --no-binary=:all:, which rejects wheels), so install each staged, platform-selected
    # wheel directly. Drive pip from the Homebrew python interpreter (the venv is built
    # without pip and, with system_site_packages disabled, can't borrow the system one),
    # targeting the venv via --python.
    brew_python = formula_opt_bin("python@3.14")/"python3.14"
    wheels, sdists = resources.partition { |r| r.url.end_with?(".whl") }

    # On macOS, cryptography is built from source and its Rust build runs
    # build_openssl.py with the venv interpreter, which must be able to import cffi at
    # that point. Install cffi (and its pycparser dep) into the venv first so the build
    # never races the cffi resource. (On Linux cryptography is a prebuilt wheel, so this
    # is just harmless ordering.)
    bootstrap, rest = sdists.partition { |r| ["cffi", "pycparser"].include?(r.name) }
    venv.pip_install bootstrap
    venv.pip_install rest
    wheels.each do |r|
      r.stage do
        system brew_python, "-m", "pip", "--python=#{libexec}/bin/python", "install",
               "--no-deps", "--no-index", "--no-build-isolation", Dir["*.whl"].first
      end
    end

    venv.pip_install_and_link buildpath
  end

  def caveats
    <<~EOS
      graphify bundles every language grammar, the MCP server (graphify-mcp),
      and the Anthropic/OpenAI providers. Optional backends are NOT bundled:
      Neo4j, FalkorDB, Postgres, video/PDF/Office ingestion, and Leiden
      clustering. To get those, install graphify's extras with pipx or uv,
      which can layer them into an isolated tool environment:

        uv tool install 'graphifyy[all]'
        pipx install 'graphifyy[neo4j,video]'

      After upgrading, reinstall the graphify skill into any agents so the
      bundled skill matches the new version (otherwise graphify warns that
      the skill is from an older release):

        graphify install
    EOS
  end

  test do
    python = libexec/"bin/python"

    # Key non-grammar modules must import (native-built crypto + tree-sitter core).
    system python, "-c", <<~PYTHON
      import cryptography, tree_sitter, pydantic, networkx, anthropic, openai, mcp
      assert cryptography.__version__
    PYTHON

    # Import EVERY bundled grammar: importing the package runs `from ._binding
    # import language`, which dlopens the compiled .so -- so this catches any
    # grammar whose native build is incomplete (e.g. a missing external scanner
    # would surface here as an unresolved-symbol ImportError), whether it was
    # built from source or vendored as a wheel.
    grammars = %w[
      bash c c_sharp commonlisp cpp elixir fortran go groovy hcl java javascript
      json julia kotlin lua objc ocaml pascal php powershell python ruby rust
      scala solidity sql swift typescript vb_dotnet verilog zig
    ]
    system python, "-c", <<~PYTHON
      import importlib
      for name in "#{grammars.join(" ")}".split():
          importlib.import_module("tree_sitter_" + name)
      print("imported", len("#{grammars.join(" ")}".split()), "grammars")
    PYTHON

    # Exercise grammars end-to-end so a broken parser table is caught too: build a
    # real parser from two representative grammars and confirm a clean (error-free)
    # tree. swift carries an external scanner; php is the grammar with no sdist at all.
    system python, "-c", <<~PYTHON
      from tree_sitter import Language, Parser
      import tree_sitter_swift, tree_sitter_php

      sw = Parser(Language(tree_sitter_swift.language()))
      tree = sw.parse(b"func greet(name: String) -> String { return \\"hi\\" }")
      assert not tree.root_node.has_error, "swift grammar produced parse errors"

      php = Parser(Language(tree_sitter_php.language_php()))
      tree = php.parse(b"<?php function greet($name) { return \\"hi $name\\"; }")
      assert not tree.root_node.has_error, "php grammar produced parse errors"
    PYTHON

    # Drive the CLI over a small repo: this runs the real ingestion pipeline and
    # writes the knowledge graph, exercising tree-sitter through graphify itself.
    (testpath/"hello.py").write <<~PY
      def greet(name):
          return f"hi {name}"
    PY
    system bin/"graphify", "update", testpath
    assert_path_exists testpath/"graphify-out/graph.json"
    assert_match version.to_s, shell_output("#{bin}/graphify --version")
  end
end
