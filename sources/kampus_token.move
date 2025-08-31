module kampus_token::kampus_coin {
    use sui::coin::{Self, Coin, TreasuryCap};
    use sui::url::{Self, Url};
    use sui::tx_context::{Self, TxContext}; // Tambahkan Self agar TxContext bisa digunakan
    use sui::transfer; // Tambahkan import untuk transfer
    use std::option; // Tambahkan import untuk option
    
    // === STRUCTS ===
    
    // One Time Witness untuk inisialisasi token
    struct KAMPUS_COIN has drop {}
    
    // === INIT FUNCTION ===
    fun init(witness: KAMPUS_COIN, ctx: &mut TxContext) {
        // Metadata token
        let (treasury_cap, metadata) = coin::create_currency<KAMPUS_COIN>(
            witness,
            9,                                          // Decimals
            b"SENI",                                  // Symbol
            b"Sempak Sahroni",                            // Name  
            b"Token untuk digitalisasi jarahan Sahroni blockchain",    // Description
            option::some<Url>(url::new_unsafe_from_bytes(b"https://res.cloudinary.com/dlsp4wsgc/image/upload/v1756632235/ideatecore_logo_xgvvc0.jpg")), // Icon URL
            ctx
        );
        
        // Transfer treasury ke deployer untuk kontrol minting
        transfer::public_transfer(treasury_cap, tx_context::sender(ctx));
        
        // Freeze metadata (tidak bisa diubah lagi)
        transfer::public_freeze_object(metadata);
    }
    
    // === MINTING FUNCTIONS ===
    
    // Mint token baru (hanya pemilik treasury)
    public fun mint(
        treasury_cap: &mut TreasuryCap<KAMPUS_COIN>,
        amount: u64,
        recipient: address,
        ctx: &mut TxContext
    ) {
        // Mint coin
        let coin = coin::mint(treasury_cap, amount, ctx);
        
        // Transfer ke recipient
        transfer::public_transfer(coin, recipient);
    }
    
    // Burn token (destroy coin)
    public fun burn(treasury_cap: &mut TreasuryCap<KAMPUS_COIN>, coin: Coin<KAMPUS_COIN>) {
        coin::burn(treasury_cap, coin);
    }
}