;;; -*- lexical-binding: t; -*-
;;;; 
;;;; AllBinary Open License Version 1 
;;;; Copyright (c) 2003 AllBinary 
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
;;;; package org.allbinary.game.layer

(defclass MultiSelectPaintable (SelectionHudPaintable)
  ((f_rootNameList :initform nil)
   (f_totalCharArray :initform nil)
   (f_rootNamesString :initform nil)
   (f_TOTAL :initform nil)
   (f_backgroundColor :initform 0)
   (f_totalWidth :initform 0)
   (f_textLine2Y :initform 0)))

    
(defun MultiSelectPaintable.jnew_0 ()
  (let ((this (make-instance 'MultiSelectPaintable)))
    (MultiSelectPaintable.jinit_0 this)
    this))

(defun MultiSelectPaintable.jinit_0 (this)
  (JR.superInit "SelectionHudPaintable" 0 this)
    (setf (slot-value this 'f_rootNameList) (BasicArrayListD.jnew_0))
    (setf (slot-value this 'f_totalCharArray) (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_CHAR_ARRAY))
    (setf (slot-value this 'f_rootNamesString) (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING))
    (setf (slot-value this 'f_TOTAL) "Total Selected: ")
    (setf (slot-value this 'f_backgroundColor) (jm_intValue_0 (slot-value (BasicColorFactory.jm_getInstance_0) 'f_GREY)))
    
    
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_updateMeasurement_1) (cl-defgeneric jm_updateMeasurement_1 (this p1)))
(cl-defmethod jm_updateMeasurement_1 ((this MultiSelectPaintable) l_graphics)
  (if (or (and l_graphics (with-no-warnings (cl-next-method-p)) (cl-find-class 'Graphics) (not (JR.instanceOf l_graphics 'Graphics)))) (cl-call-next-method)
  (let (l_font)
    (cl-block jreturn
        (JR.superCall (quote SelectionHudPaintable) (function jm_updateMeasurement_1) this l_graphics)
        (setf l_font (jm_getFont_0 l_graphics))
        (setf (JR.lexicalField this 'f_totalWidth) (jm_stringWidth_1 l_font (JR.lexicalField this 'f_TOTAL)))
        (setf (JR.lexicalField this 'f_textLine2Y) (JR.i32 (+ (JR.lexicalField this 'f_y) (jm_getHeight_0 l_font))))))))

    
(unless (fboundp 'jm_update_1) (cl-defgeneric jm_update_1 (this p1)))
(cl-defmethod jm_update_1 ((this MultiSelectPaintable) l_list)
  (let (l_size l_rtsLayer l_index l_COMMA_SEP l_stringBuffer l_rootName)
    (cl-block jreturn
        (jm_clear_0 this)
        (setf l_size (jm_size_0 l_list))
        (setf (JR.lexicalField this 'f_totalCharArray) (jm_getCharArray_1 (jm_getPrimitiveLongUtil_0 this) l_size))
        (progn
            (setf l_index (JR.i32 (- (jm_size_0 l_list) 1)))
            (cl-block jbreak (while (>= l_index 0)
                (cl-block jcontinue
            (setf l_rtsLayer (jm_get_1 l_list l_index))
            (if (not (jm_contains_1 (JR.lexicalField this 'f_rootNameList) (jm_getRootName_0 l_rtsLayer)))
                (progn
                (jm_add_1 (JR.lexicalField this 'f_rootNameList) (jm_getRootName_0 l_rtsLayer)))))
                (setf l_index (JR.i32 (- l_index 1))))))
        (setf l_COMMA_SEP (slot-value (CommonSeps.jm_getInstance_0) 'f_COMMA_SEP))
        (setf l_stringBuffer (StringMaker.jnew_0))
        (progn
            (setf l_index (JR.i32 (- (jm_size_0 (JR.lexicalField this 'f_rootNameList)) 1)))
            (cl-block jbreak (while (>= l_index 0)
                (cl-block jcontinue
            (setf l_rootName (jm_get_1 (JR.lexicalField this 'f_rootNameList) l_index))
            (jm_append_1 l_stringBuffer l_rootName)
            (if (/= l_index 0)
                (progn
                (jm_append_1 l_stringBuffer l_COMMA_SEP))))
                (setf l_index (JR.i32 (- l_index 1))))))
        (setf (JR.lexicalField this 'f_rootNamesString) (jm_toString_0 l_stringBuffer)))))

    
(unless (fboundp 'jm_clear_0) (cl-defgeneric jm_clear_0 (this)))
(cl-defmethod jm_clear_0 ((this MultiSelectPaintable))
  (let ()
    (cl-block jreturn
        (jm_clear_0 (JR.lexicalField this 'f_rootNameList)))))

    
(unless (fboundp 'jm_paint_1) (cl-defgeneric jm_paint_1 (this p1)))
(cl-defmethod jm_paint_1 ((this MultiSelectPaintable) l_graphics)
  (if (or (and l_graphics (with-no-warnings (cl-next-method-p)) (cl-find-class 'Graphics) (not (JR.instanceOf l_graphics 'Graphics)))) (cl-call-next-method)
  (let ()
    (cl-block jreturn
        (jm_setColor_1 l_graphics (JR.lexicalField this 'f_backgroundColor))
        (jm_drawRect_4 l_graphics (jm_getX_0 this) (JR.lexicalField this 'f_y) (jm_getWidth_0 this) (jm_getHeight_0 this))
        (jm_setColor_1 l_graphics (jm_getColor_0 this))
        (jm_drawString_4 l_graphics (JR.lexicalField this 'f_TOTAL) (JR.lexicalField this 'f_textX) (JR.lexicalField this 'f_y) 0)
        (jm_drawChars_6 l_graphics (JR.lexicalField this 'f_totalCharArray) 0 (jm_getCurrentTotalDigits_0 (jm_getPrimitiveLongUtil_0 this)) (JR.i32 (+ (JR.lexicalField this 'f_textX) (JR.lexicalField this 'f_totalWidth))) (JR.lexicalField this 'f_y) 0)
        (jm_drawString_4 l_graphics (JR.lexicalField this 'f_rootNamesString) (JR.lexicalField this 'f_textX) (JR.lexicalField this 'f_textLine2Y) 0)))))
(JR.inheritStatics "MultiSelectPaintable" "SelectionHudPaintable")


(JR.classPackage "MultiSelectPaintable" "org.allbinary.game.layer")

