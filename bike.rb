class Pannier
  MAX_PANNIER_ITEMS = 10

  def initialize
    @contents = []
  end

  def add(item)
    if @contents.size < MAX_PANNIER_ITEMS
      @contents << item
    else
      raise "Pannier is full"
    end
  end

  def remove(item)
    @contents.delete(item)
  end

  def size
    @contents.size
  end

  def remaining_capacity
    MAX_PANNIER_ITEMS - @contents.size
  end
end

class RentalStatus
  def initialize
    @rented = false
  end
  
   def rent!
    raise "Bike is already rented" if rented?
    @rented = true
  end

  def rented?
    @rented
  end
end

class Bike

  STANDARD_WEIGHT = 200 # lbs

  attr_reader :id, :color, :price, :weight

  def initialize(id, color, price, weight = STANDARD_WEIGHT)
    @id = id
    @color = color
    @price = price
    @weight = weight
    @rental_status = RentalStatus.new
    @pannier = Pannier.new
  end

  def rent!
    @rental_status.rent!
  end

  def rented?
    @rental_status.rented?
  end

  def add_cargo(item)
    @pannier.add(item)
  end

  def remove_cargo(item)
    @pannier.remove(item)
  end


  def remaining_capacity
    @pannier.remaining_capacity
  end
end
