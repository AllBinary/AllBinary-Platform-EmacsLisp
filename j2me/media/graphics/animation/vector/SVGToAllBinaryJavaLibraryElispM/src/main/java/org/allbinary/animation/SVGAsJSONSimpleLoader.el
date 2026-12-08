;;; -*- lexical-binding: t; -*-
;;;;
;;;; AllBinary Open License Version 1
;;;; Copyright (c) 2011 AllBinary
;;;; 
;;;; By agreeing to this license you and any business entity you represent are
;;;; legally bound to the AllBinary Open License Version 1 legal agreement.
;;;; 
;;;; You may obtain the AllBinary Open License Version 1 legal agreement from
;;;; AllBinary or the root directory of AllBinary's AllBinary Platform repository.
;;;; 
;;;; Created By: Travis Berthelot
;;;;  
;;;; Generated Code Do Not Modify
;;;; package org.allbinary.animation

(defclass SVGAsJSONSimpleLoader (JObject)
  ((f_graphicsStrings :initform nil)
   (f_shapeTypeFactory :initform nil)
   (f_KEY_SVG :initform nil)
   (f_KEY_X1 :initform nil)
   (f_KEY_Y1 :initform nil)
   (f_KEY_X2 :initform nil)
   (f_KEY_Y2 :initform nil)
   (f_KEY_CX :initform nil)
   (f_KEY_CY :initform nil)
   (f_KEY_R :initform nil)
   (f_KEY_X :initform nil)
   (f_KEY_Y :initform nil)
   (f_ERROR_PARSE_SVG_JSON :initform nil)
   (f_ERROR_MISSING_KEY_PREFIX :initform nil)
   (f_ERROR_INVALID_NUMBER_PREFIX :initform nil)
   (f_ERROR_EXPECTED_OBJECT_PREFIX :initform nil)
   (f_EMPTY_POINTS :initform nil)
   (f_SHAPE_SEPARATOR :initform nil)
   (f_CIRCLE_SEGMENTS :initform 0)))

(defvar SVGAsJSONSimpleLoader.jcell_instance :jnone)
(defun SVGAsJSONSimpleLoader.jstatic_instance ()
  (when (eq SVGAsJSONSimpleLoader.jcell_instance :jnone) (setq SVGAsJSONSimpleLoader.jcell_instance nil) (setq SVGAsJSONSimpleLoader.jcell_instance (SVGAsJSONSimpleLoader.jnew_0)))
  SVGAsJSONSimpleLoader.jcell_instance)
(defun SVGAsJSONSimpleLoader.jset_instance (value) (setq SVGAsJSONSimpleLoader.jcell_instance value))
(gv-define-simple-setter SVGAsJSONSimpleLoader.jstatic_instance SVGAsJSONSimpleLoader.jset_instance)

(defun SVGAsJSONSimpleLoader.jnew_0 ()
  (let ((this (make-instance 'SVGAsJSONSimpleLoader)))
    (SVGAsJSONSimpleLoader.jinit_0 this)
    this))

(defun SVGAsJSONSimpleLoader.jinit_0 (this)
    (setf (slot-value this 'f_graphicsStrings) (GraphicsStrings.jm_getInstance_0))
    (setf (slot-value this 'f_shapeTypeFactory) (ShapeTypeFactory.jm_getInstance_0))
    (setf (slot-value this 'f_KEY_SVG) "svg")
    (setf (slot-value this 'f_KEY_X1) "x1")
    (setf (slot-value this 'f_KEY_Y1) "y1")
    (setf (slot-value this 'f_KEY_X2) "x2")
    (setf (slot-value this 'f_KEY_Y2) "y2")
    (setf (slot-value this 'f_KEY_CX) "cx")
    (setf (slot-value this 'f_KEY_CY) "cy")
    (setf (slot-value this 'f_KEY_R) "r")
    (setf (slot-value this 'f_KEY_X) (slot-value (PositionStrings.jm_getInstance_0) 'f_X))
    (setf (slot-value this 'f_KEY_Y) (slot-value (PositionStrings.jm_getInstance_0) 'f_Y))
    (setf (slot-value this 'f_ERROR_PARSE_SVG_JSON) "Unable to parse SVG JSON")
    (setf (slot-value this 'f_ERROR_MISSING_KEY_PREFIX) "Missing key: ")
    (setf (slot-value this 'f_ERROR_INVALID_NUMBER_PREFIX) "Invalid number for key: ")
    (setf (slot-value this 'f_ERROR_EXPECTED_OBJECT_PREFIX) "Expected object for: ")
    (setf (slot-value this 'f_EMPTY_POINTS) (PrimitiveIntUtil.jm_getTwoDimensionalArrayInstance_0))
    (setf (slot-value this 'f_SHAPE_SEPARATOR) (vector 1000 1000))
    (setf (slot-value this 'f_CIRCLE_SEGMENTS) 16)
  this)

    
(defun SVGAsJSONSimpleLoader.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (SVGAsJSONSimpleLoader.jstatic_instance)))))

    
(unless (fboundp 'jm_load_1) (cl-defgeneric jm_load_1 (this p1)))
(cl-defmethod jm_load_1 ((this SVGAsJSONSimpleLoader) l_svgAsJson)
  (let (l_root l_svgValue l_svg l_pointVector l_objectArray l_size l_key l_value l_index)
    (cl-block jreturn
        (if (null l_svgAsJson)
            (progn
            (cl-return-from jreturn (JR.lexicalField this 'f_EMPTY_POINTS))))
        (condition-case jcaught (progn
            (setf l_root (JSONObject.jnew_1 l_svgAsJson))
            (setf l_svgValue (jm_opt_1 l_root (JR.lexicalField this 'f_KEY_SVG)))
            (setf l_svg (if (null l_svgValue) l_root (jm_asObject_2 this l_svgValue (JR.lexicalField this 'f_KEY_SVG))))
            (setf l_pointVector (BasicArrayListD.jnew_0))
            (setf l_objectArray (jm_keysAsArray_0 l_svg))
            (setf l_size (length l_objectArray))
            (progn
                (setf l_index 0)
                (cl-block jbreak (while (< l_index l_size)
                    (cl-block jcontinue
                (setf l_key (aref l_objectArray l_index))
                (setf l_value (jm_opt_1 l_svg l_key))
                (if (jm_equals_1 (slot-value (JR.lexicalField this 'f_shapeTypeFactory) 'f_KEY_LINE) l_key)
                    (progn
                    (jm_addShapes_3 this l_pointVector l_value (slot-value (JR.lexicalField this 'f_shapeTypeFactory) 'f_LINE)))
                    (if (jm_equals_1 (JR.lexicalField this 'f_shapeTypeFactory) l_key)
                    (progn
                    (jm_addShapes_3 this l_pointVector l_value (slot-value (JR.lexicalField this 'f_shapeTypeFactory) 'f_CIRCLE)))
                    (if (or (jm_equals_1 (slot-value (JR.lexicalField this 'f_shapeTypeFactory) 'f_KEY_RECT) l_key) (jm_equals_1 (slot-value (JR.lexicalField this 'f_shapeTypeFactory) 'f_KEY_RECTANGLE) l_key))
                    (progn
                    (jm_addShapes_3 this l_pointVector l_value (slot-value (JR.lexicalField this 'f_shapeTypeFactory) 'f_RECTANGLE)))))))
                    (setf l_index (JR.i32 (+ l_index 1))))))
            (cl-return-from jreturn (jm_toPoints_1 this l_pointVector))) (error (cond
 ((JR.catchMatches jcaught (quote (JSONException ))) (let ((l_e (JR.caught jcaught)))
            (JR.throw (JR.newException "IllegalArgumentException" (JR.lexicalField this 'f_ERROR_PARSE_SVG_JSON) l_e)))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_addShapes_3) (cl-defgeneric jm_addShapes_3 (this p1 p2 p3)))
(cl-defmethod jm_addShapes_3 ((this SVGAsJSONSimpleLoader) l_pointVector l_value l_shapeType)
  (let (l_array l_size l_index)
    (cl-block jreturn
        (if (JR.instanceOf l_value 'JSONArray)
            (progn
            (setf l_array l_value)
            (setf l_size (jm_length_0 l_array))
            (progn
                (setf l_index 0)
                (cl-block jbreak (while (< l_index l_size)
                    (cl-block jcontinue
                (jm_addShape_3 this l_pointVector (jm_opt_1 l_array l_index) l_shapeType))
                    (setf l_index (JR.i32 (+ l_index 1)))))))
            (progn
            (jm_addShape_3 this l_pointVector l_value l_shapeType))))))

    
(unless (fboundp 'jm_addShape_3) (cl-defgeneric jm_addShape_3 (this p1 p2 p3)))
(cl-defmethod jm_addShape_3 ((this SVGAsJSONSimpleLoader) l_pointVector l_value l_shapeType)
  (let (l_shape)
    (cl-block jreturn
        (setf l_shape (jm_asObject_2 this l_value (jm_getName_0 l_shapeType)))
        (if (eq l_shapeType (slot-value (JR.lexicalField this 'f_shapeTypeFactory) 'f_LINE))
            (progn
            (jm_addLine_2 this l_pointVector l_shape))
            (if (eq l_shapeType (slot-value (JR.lexicalField this 'f_shapeTypeFactory) 'f_CIRCLE))
            (progn
            (jm_addCircle_2 this l_pointVector l_shape))
            (progn
            (jm_addRectangle_2 this l_pointVector l_shape)))))))

    
(unless (fboundp 'jm_addLine_2) (cl-defgeneric jm_addLine_2 (this p1 p2)))
(cl-defmethod jm_addLine_2 ((this SVGAsJSONSimpleLoader) l_pointVector l_line)
  (let ()
    (cl-block jreturn
        (jm_addPoint_3 this l_pointVector (jm_readInt_2 this l_line (JR.lexicalField this 'f_KEY_X1)) (jm_readInt_2 this l_line (JR.lexicalField this 'f_KEY_Y1)))
        (jm_addPoint_3 this l_pointVector (jm_readInt_2 this l_line (JR.lexicalField this 'f_KEY_X2)) (jm_readInt_2 this l_line (JR.lexicalField this 'f_KEY_Y2)))
        (jm_addSeparator_1 this l_pointVector))))

    
(unless (fboundp 'jm_addCircle_2) (cl-defgeneric jm_addCircle_2 (this p1 p2)))
(cl-defmethod jm_addCircle_2 ((this SVGAsJSONSimpleLoader) l_pointVector l_circle)
  (let (l_cx l_cy l_radius l_angle l_x l_y l_index)
    (cl-block jreturn
        (setf l_cx (jm_readInt_2 this l_circle (JR.lexicalField this 'f_KEY_CX)))
        (setf l_cy (jm_readInt_2 this l_circle (JR.lexicalField this 'f_KEY_CY)))
        (setf l_radius (jm_readInt_2 this l_circle (JR.lexicalField this 'f_KEY_R)))
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (<= l_index (JR.lexicalField this 'f_CIRCLE_SEGMENTS))
                (cl-block jcontinue
            (setf l_angle (/ (* (* (Math.jstatic_PI) 2.0) (float l_index)) (float (JR.lexicalField this 'f_CIRCLE_SEGMENTS))))
            (setf l_x (JR.i32 (JR.math_round (+ (float l_cx) (* (cos l_angle) (float l_radius))))))
            (setf l_y (JR.i32 (JR.math_round (+ (float l_cy) (* (sin l_angle) (float l_radius))))))
            (jm_addPoint_3 this l_pointVector l_x l_y))
                (setf l_index (JR.i32 (+ l_index 1))))))
        (jm_addSeparator_1 this l_pointVector))))

    
(unless (fboundp 'jm_addRectangle_2) (cl-defgeneric jm_addRectangle_2 (this p1 p2)))
(cl-defmethod jm_addRectangle_2 ((this SVGAsJSONSimpleLoader) l_pointVector l_rectangle)
  (let (l_x l_y l_width l_height)
    (cl-block jreturn
        (setf l_x (jm_readInt_3 this l_rectangle (JR.lexicalField this 'f_KEY_X) 0))
        (setf l_y (jm_readInt_3 this l_rectangle (JR.lexicalField this 'f_KEY_Y) 0))
        (setf l_width (jm_readInt_2 this l_rectangle (slot-value (JR.lexicalField this 'f_graphicsStrings) 'f_WIDTH)))
        (setf l_height (jm_readInt_2 this l_rectangle (slot-value (JR.lexicalField this 'f_graphicsStrings) 'f_HEIGHT)))
        (jm_addPoint_3 this l_pointVector l_x l_y)
        (jm_addPoint_3 this l_pointVector (JR.i32 (+ l_x l_width)) l_y)
        (jm_addPoint_3 this l_pointVector (JR.i32 (+ l_x l_width)) (JR.i32 (+ l_y l_height)))
        (jm_addPoint_3 this l_pointVector l_x (JR.i32 (+ l_y l_height)))
        (jm_addPoint_3 this l_pointVector l_x l_y)
        (jm_addSeparator_1 this l_pointVector))))

    
(unless (fboundp 'jm_addPoint_3) (cl-defgeneric jm_addPoint_3 (this p1 p2 p3)))
(cl-defmethod jm_addPoint_3 ((this SVGAsJSONSimpleLoader) l_pointVector l_x l_y)
  (let ()
    (cl-block jreturn
        (jm_add_1 l_pointVector (vector l_x l_y)))))

    
(unless (fboundp 'jm_addSeparator_1) (cl-defgeneric jm_addSeparator_1 (this p1)))
(cl-defmethod jm_addSeparator_1 ((this SVGAsJSONSimpleLoader) l_pointVector)
  (let ()
    (cl-block jreturn
        (jm_add_1 l_pointVector (vector (aref (JR.lexicalField this 'f_SHAPE_SEPARATOR) 0) (aref (JR.lexicalField this 'f_SHAPE_SEPARATOR) 1))))))

    
(unless (fboundp 'jm_readInt_2) (cl-defgeneric jm_readInt_2 (this p1 p2)))
(cl-defmethod jm_readInt_2 ((this SVGAsJSONSimpleLoader) l_anyType l_key)
  (let (l_value)
    (cl-block jreturn
        (setf l_value (jm_get_1 l_anyType l_key))
        (if (null l_value)
            (progn
            (JR.throw (JR.newException "IllegalArgumentException" (JR.concat (JR.lexicalField this 'f_ERROR_MISSING_KEY_PREFIX) l_key)))))
        (cl-return-from jreturn (jm_toInt_2 this l_value l_key)))))

    
(unless (fboundp 'jm_readInt_3) (cl-defgeneric jm_readInt_3 (this p1 p2 p3)))
(cl-defmethod jm_readInt_3 ((this SVGAsJSONSimpleLoader) l_anyType l_key l_defaultValue)
  (let (l_value)
    (cl-block jreturn
        (condition-case jcaught (progn
            (if (jm_has_1 l_anyType l_key)
                (progn
                (setf l_value (jm_get_1 l_anyType l_key))
                (cl-return-from jreturn (jm_toInt_2 this l_value l_key))))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (jm_printStackTrace_0 l_e))) (t (signal (car jcaught) (cdr jcaught))))))
        (cl-return-from jreturn l_defaultValue))))

    
(unless (fboundp 'jm_toInt_2) (cl-defgeneric jm_toInt_2 (this p1 p2)))
(cl-defmethod jm_toInt_2 ((this SVGAsJSONSimpleLoader) l_value l_key)
  (let ()
    (cl-block jreturn
        (if (numberp l_value)
            (progn
            (cl-return-from jreturn (JR.i32 (JR.math_round (jm_doubleValue_0 l_value))))))
        (if (stringp l_value)
            (progn
            (cl-return-from jreturn (JR.i32 (JR.math_round (Double.jm_parseDouble_1 l_value))))))
        (JR.throw (JR.newException "IllegalArgumentException" (JR.concat (JR.lexicalField this 'f_ERROR_INVALID_NUMBER_PREFIX) l_key))))))

    
(unless (fboundp 'jm_asObject_2) (cl-defgeneric jm_asObject_2 (this p1 p2)))
(cl-defmethod jm_asObject_2 ((this SVGAsJSONSimpleLoader) l_value l_name)
  (let ()
    (cl-block jreturn
        (if (JR.instanceOf l_value 'JSONObject)
            (progn
            (cl-return-from jreturn l_value)))
        (JR.throw (JR.newException "IllegalArgumentException" (JR.concat (JR.lexicalField this 'f_ERROR_EXPECTED_OBJECT_PREFIX) l_name))))))

    
(unless (fboundp 'jm_toPoints_1) (cl-defgeneric jm_toPoints_1 (this p1)))
(cl-defmethod jm_toPoints_1 ((this SVGAsJSONSimpleLoader) l_pointVector)
  (let (l_points l_point l_index)
    (cl-block jreturn
        (if (= (jm_size_0 l_pointVector) 0)
            (progn
            (cl-return-from jreturn (JR.lexicalField this 'f_EMPTY_POINTS))))
        (setf l_points (JR.newArray 0 (jm_size_0 l_pointVector) 2))
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index (jm_size_0 l_pointVector))
                (cl-block jcontinue
            (setf l_point (jm_get_1 l_pointVector l_index))
            (setf (aref l_points l_index) l_point))
                (setf l_index (JR.i32 (+ l_index 1))))))
        (cl-return-from jreturn l_points))))

    
(defun SVGAsJSONSimpleLoader.jm_main_1 (l_args)
  (let (l_svgAsJson l_points l_stringBuilder l_size l_size2 l_index2 l_index)
    (cl-block jreturn
        (setf l_svgAsJson (JR.concat (JR.concat (JR.concat (JR.concat (JR.concat (JR.concat (JR.concat (JR.concat (JR.concat (JR.unescape "{\\\"svg\\\": {\\n") (JR.unescape "    \\\"rect\\\": {\\n")) (JR.unescape "        \\\"width\\\": 20,\\n")) (JR.unescape "        \\\"fill\\\": \\\"#008c00\\\",\\n")) (JR.unescape "        \\\"height\\\": 20\\n")) (JR.unescape "    },\\n")) (JR.unescape "    \\\"xmlns\\\": \\\"http://www.w3.org/2000/svg\\\",\\n")) (JR.unescape "    \\\"width\\\": 20,\\n")) (JR.unescape "    \\\"height\\\": 20\\n")) (JR.unescape "}}\\n")))
        (setf l_points (jm_load_1 (SVGAsJSONSimpleLoader.jm_getInstance_0) l_svgAsJson))
        (setf l_stringBuilder (StringMaker.jnew_0))
        (setf l_size (length l_points))
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index l_size)
                (cl-block jcontinue
            (setf l_size2 (length (aref l_points l_index)))
            (progn
                (setf l_index2 0)
                (cl-block jbreak (while (< l_index2 l_size2)
                    (cl-block jcontinue
                (jm_appendint_1 l_stringBuilder (JR.i32 (aref (aref l_points l_index) l_index2)))
                (jm_append_1 l_stringBuilder (slot-value (CommonSeps.jm_getInstance_0) 'f_COMMA)))
                    (setf l_index2 (JR.i32 (+ l_index2 1)))))))
                (setf l_index (JR.i32 (+ l_index 1))))))
        (JR.println (jm_toString_0 l_stringBuilder)))))


(JR.classPackage "SVGAsJSONSimpleLoader" "org.allbinary.animation")

