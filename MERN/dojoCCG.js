class Card{
    constructor(name,cost){
        this.name=name;
        this.cost=cost;
    }
}

class Unit extends Card{
    constructor(name,cost,power,res){
        super(name,cost);
        this.power=power;
        this.res=res;
    }

    attack(target) {
        if(target instanceof Unit && target !== this) {
            target.res -= this.power;
        }

        else {
        throw new Error( "Target must be a unit and unit must not attack it self!" );
    }
    }

}

class Effect extends Card{
    constructor(name,cost,text,stat,magnitude){
        super(name,cost);
        this.text = text;
        this.stat = stat;
        this.magnitude = magnitude;
    }

    play(target) {
    if(target instanceof Unit) {
        // implement card text here
        if (this.stat === "res") {
            target.res += this.magnitude;
        }
        else if (this.stat === "power") {
            target.power += this.magnitude
        }
        
    } else {
        throw new Error( "Target must be a unit!" );
    }
}
}

const ninja = new Unit("bashar", 5, 3, 4);
const ninja2 = new Unit("mohammad", 8, 4, 9);
const spell = new Effect("spell" , 2, "you have been spelled", "res" , 7);
const gift = new Effect("give", 3, "you have been given power", "power", 6)
spell.play(ninja);
gift.play(ninja)
ninja2.attack(ninja);
console.log(ninja);
