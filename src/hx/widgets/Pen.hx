package hx.widgets;

import cpp.Pointer;
import wx.widgets.Pen in WxPen;
import wx.widgets.Colour in WxColour;

class Pen extends GDIObject {

    /** Alpha is a byte (0–255), used when drawing with GraphicsContext. */
    public function new(colour:Int = 0x000000, width:Int = 1, alpha:Int = 255) {
        _ref = WxPen.createInstance().reinterpret();
        var temp = Colour.createRgbaPointer(colour, alpha);
        penRef.ptr.setColour(temp.ref);
        temp.destroy();
        this.width = width;
    }

    //////////////////////////////////////////////////////////////////////////////////////////////////////////
    // Instance functions
    //////////////////////////////////////////////////////////////////////////////////////////////////////////
    public var colour(get, set):Int;
    private function get_colour():Int {
        return penRef.ptr.getColour().GetRGB();
    }
    @:access(hx.widgets.Colour)
    private function set_colour(value:Int):Int {
        var temp:Pointer<WxColour> = WxColour.createInstance(Colour.convertColor(value));
        penRef.ptr.setColour(temp.ref);
        temp.destroy();
        return value;
    }

    public var width(get, set):Int;
    private function get_width():Int {
        return penRef.ptr.getWidth();
    }
    private function set_width(value:Int):Int {
        penRef.ptr.setWidth(value);
        return value;
    }

    //////////////////////////////////////////////////////////////////////////////////////////////////////////
    // Helpers
    //////////////////////////////////////////////////////////////////////////////////////////////////////////
    private var penRef(get, null):Pointer<WxPen>;
    private function get_penRef():Pointer<WxPen> {
        return _ref.reinterpret();
    }

}
