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

const redNinja = new Unit("Red Belt Ninja", 3, 3, 4);
const hardAlgorithm = new Effect("Hard Algorithm", 2, "increase resilience by 3", "res", 3);

hardAlgorithm.play(redNinja);

const blackNinja = new Unit("Black Belt Ninja", 4, 5, 4);
const rejection = new Effect("Unhandled Promise Rejection", 1, "reduce resilience by 2", "res", -2);

rejection.play(redNinja);

const pairProgramming = new Effect("Pair Programming", 3, "increase power by 2", "power", 2);

pairProgramming.play(redNinja);
redNinja.attack(blackNinja);

console.log(redNinja);
console.log(blackNinja);
