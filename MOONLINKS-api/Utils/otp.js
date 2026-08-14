const crypto= require('crypto')

const generateOTP=(length=6)=>{
    const buffer=crypto.randomBytes(length)
    let otp=''
    for(let byte of buffer){
        otp+= (byte%10).toString()
    }
    return otp
}

module.exports={generateOTP}