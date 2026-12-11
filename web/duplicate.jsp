<script>
document.addEventListener("DOMContentLoaded", function () {
    var web3;
    var contract;

    function initWeb3() {
        if (typeof window.ethereum === "undefined") {
            alert("Please install MetaMask first!");
            return;
        }

        web3 = new Web3(window.ethereum);
        window.ethereum.enable().then(function () {
            var contractAddress = "0xd925D68E3688BDB14ff29D531C31a71CD8cb2b27"; // ? Replace with your contract address
            var abi = [
                {"inputs":[{"internalType":"string","name":"_name","type":"string"},{"internalType":"uint256","name":"_price","type":"uint256"},{"internalType":"string","name":"_description","type":"string"},{"internalType":"uint256","name":"_startTime","type":"uint256"},{"internalType":"uint256","name":"_endTime","type":"uint256"},{"internalType":"string","name":"_imageUrl","type":"string"}],"name":"addProduct","outputs":[],"stateMutability":"nonpayable","type":"function"},
                {"inputs":[{"internalType":"uint256","name":"_productId","type":"uint256"}],"name":"getProduct","outputs":[{"internalType":"string","name":"name","type":"string"},{"internalType":"uint256","name":"price","type":"uint256"},{"internalType":"string","name":"description","type":"string"},{"internalType":"uint256","name":"startTime","type":"uint256"},{"internalType":"uint256","name":"endTime","type":"uint256"},{"internalType":"string","name":"imageUrl","type":"string"},{"internalType":"address","name":"manufacturer","type":"address"}],"stateMutability":"view","type":"function"},
                {"inputs":[],"name":"productCount","outputs":[{"internalType":"uint256","name":"","type":"uint256"}],"stateMutability":"view","type":"function"}
            ];

            contract = new web3.eth.Contract(abi, contractAddress);
            console.log("? Connected to contract:", contractAddress);

            // Load blockchain data
            displayProducts();
        });
    }

    function addProductToBlockchain() {
        web3.eth.getAccounts().then(function (accounts) {
            var productName = document.getElementById('productName').value;
            var quantity = document.getElementById('quantity').value;
            var description = document.getElementById('description').value;
            var startTime = new Date(document.getElementById('start').value).getTime() / 1000;
            var endTime = new Date(document.getElementById('End').value).getTime() / 1000;
            var imageHash = "image_placeholder";

            contract.methods.addProduct(
                productName,
                quantity,
                description,
                startTime,
                endTime,
                imageHash
            ).send({ from: accounts[0] })
            .then(function () {
                alert("? Product added to blockchain!");
                displayProducts(); // Refresh after adding
            })
            .catch(function (error) {
                console.error("? Error adding product:", error);
                alert("Failed to add product. Check console.");
            });
        });
    }

    function displayProducts() {
        contract.methods.productCount().call(function (err, count) {
            if (err) {
                console.error("Error getting product count:", err);
                return;
            }

            var container = document.getElementById("productContainer");
            container.innerHTML = "";

            if (count == 0) {
                container.innerHTML = "<p>No products found on blockchain.</p>";
                return;
            }

            for (var i = 1; i <= count; i++) {
                (function (index) {
                    contract.methods.getProduct(index).call(function (err, product) {
                        if (!err && product.name) {
                            var card = document.createElement("div");
                            card.className = "product-card";
                            card.style.border = "1px solid #ccc";
                            card.style.borderRadius = "10px";
                            card.style.padding = "15px";
                            card.style.marginBottom = "10px";
                            card.style.background = "#f8f9fa";

                            card.innerHTML =
                                "<h4>Product ID: " + index + "</h4>" +
                                "<p><b>Name:</b> " + product.name + "</p>" +
                                "<p><b>Price:</b> " + product.price + " wei</p>" +
                                "<p><b>Description:</b> " + product.description + "</p>" +
                                "<p><b>Image URL:</b> " + product.imageUrl + "</p>" +
                                "<p><b>Manufacturer:</b> " + product.manufacturer + "</p>";

                            container.appendChild(card);
                        }
                    });
                })(i);
            }
        });
    }

    // Handle form submit
    var form = document.getElementById("addProductForm");
    if (form) {
        form.addEventListener("submit", function (event) {
            event.preventDefault();
            addProductToBlockchain();
            this.submit(); // send to DB
        });
    }

    initWeb3();
});
</script>

<!-- Where products will appear -->
<!-- <div id="productContainer"></div>-->

