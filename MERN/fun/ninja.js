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
