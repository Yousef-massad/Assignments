class Ninja{
    constructor(name,health = 0,speed = 3, strength = 3){
        this.name=name;
        this.health=health;
        this.speed=speed;
        this.strength=strength;
    }

    sayName(){
        return console.log(`hello ${this.name}`);
    }

    showStats(){
        return console.log(`ur health is ${this.health}, and ur speed is ${this.speed}, and ur strength is ${this.strength}`);
    }

    drinkSake(){
        this.health += 10;
    }

}

const ninja1 = new Ninja("Hyabusa");
ninja1.drinkSake();
ninja1.sayName();
ninja1.showStats();

console.log("-------------------------------------------------------------------")

class Sensei extends Ninja{
    constructor(name, health = 200, speed = 10, strength = 10, wisdom = 10){
       super(name,health,speed,strength);
        this.wisdom = wisdom;
    }

    speakWisdom(){
        this.drinkSake()
        return console.log(`hello ${this.name} ur health is ${this.health}, and ur speed is ${this.speed}, and ur strength is ${this.strength}, you will be a full stack developer in 1 month`);
    }
}


// example output
const superSensei = new Sensei("Master Splinter");
superSensei.speakWisdom();
// -> "What one programmer can do in one month, two programmers can do in two months."
