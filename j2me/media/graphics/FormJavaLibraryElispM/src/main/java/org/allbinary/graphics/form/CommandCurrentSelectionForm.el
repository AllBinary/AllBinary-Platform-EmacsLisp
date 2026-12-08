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
;;;; package org.allbinary.graphics.form

(defclass CommandCurrentSelectionForm (ScrollCurrentSelectionForm)
  ((f_selectedAnimationArray :initform nil)
   (f_unSelectedAnimationArray :initform nil)))

(JR.registerInterfaces (quote CommandCurrentSelectionForm) (quote (UpdateMyFontInterface )))

    
(defun CommandCurrentSelectionForm.jnew_6 (l_title l_items l_border l_moveForSmallScreen l_backgroundBasicColor l_foregroundBasicColor)
  (let ((this (make-instance 'CommandCurrentSelectionForm)))
    (CommandCurrentSelectionForm.jinit_6 this l_title l_items l_border l_moveForSmallScreen l_backgroundBasicColor l_foregroundBasicColor)
    this))

(defun CommandCurrentSelectionForm.jinit_6 (this l_title l_items l_border l_moveForSmallScreen l_backgroundBasicColor l_foregroundBasicColor)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "ScrollCurrentSelectionForm" 8 this l_title l_items (ItemPaintableFactory.jm_getInstance_0) l_border (JR.i32 (- 3)) l_moveForSmallScreen l_backgroundBasicColor l_foregroundBasicColor)
    (setf (slot-value this 'f_selectedAnimationArray) (JR.newArray nil 16))
    (setf (slot-value this 'f_unSelectedAnimationArray) (JR.newArray nil 16)) nil)
        (jm_initAnimations_0 this)
        (jm_addAll_1 this l_items)))
  this)

    
(unless (fboundp 'jm_updateMeasurement_1) (cl-defgeneric jm_updateMeasurement_1 (this p1)))
(cl-defmethod jm_updateMeasurement_1 ((this CommandCurrentSelectionForm) l_graphics)
  (if (or (and l_graphics (with-no-warnings (cl-next-method-p)) (cl-find-class 'Graphics) (not (JR.instanceOf l_graphics 'Graphics)))) (cl-call-next-method)
  (let ()
    (cl-block jreturn
        (jm_updateAll_2 this l_graphics (jm_getAllitems_0 this))
        (JR.superCall (quote ScrollCurrentSelectionForm) (function jm_updateMeasurement_1) this l_graphics)))))

    
(unless (fboundp 'jm_initAnimations_0) (cl-defgeneric jm_initAnimations_0 (this)))
(cl-defmethod jm_initAnimations_0 ((this CommandCurrentSelectionForm))
  (let (l_nullAnimation l_index)
    (cl-block jreturn
        (setf l_nullAnimation (jm_getInstance_1 (NullAnimationFactory.jm_getFactoryInstance_0) 0))
        (progn
            (setf l_index (length (JR.lexicalField this 'f_selectedAnimationArray)))
            (cl-block jbreak (while (>= (setf l_index (JR.i32 (- l_index 1))) 0)
                (cl-block jcontinue
            (setf (aref (JR.lexicalField this 'f_selectedAnimationArray) l_index) l_nullAnimation)))))
        (progn
            (setf l_index (length (JR.lexicalField this 'f_unSelectedAnimationArray)))
            (cl-block jbreak (while (>= (setf l_index (JR.i32 (- l_index 1))) 0)
                (cl-block jcontinue
            (setf (aref (JR.lexicalField this 'f_unSelectedAnimationArray) l_index) l_nullAnimation))))))))

    
(unless (fboundp 'jm_addAll_1) (cl-defgeneric jm_addAll_1 (this p1)))
(cl-defmethod jm_addAll_1 ((this CommandCurrentSelectionForm) l_items)
  (let (l_index)
    (cl-block jreturn
        (progn
            (setf l_index (length l_items))
            (cl-block jbreak (while (>= (setf l_index (JR.i32 (- l_index 1))) 0)
                (cl-block jcontinue
            (jm_addAt_2 this l_index (aref l_items l_index)))))))))

    
(unless (fboundp 'jm_addAt_2) (cl-defgeneric jm_addAt_2 (this p1 p2)))
(cl-defmethod jm_addAt_2 ((this CommandCurrentSelectionForm) l_index l_item)
  (let (l_basicColorFactory l_buttonColor l_selectedButtonColor l_width l_height l_adjustedBorder l_offset l_rectWidth l_rectHeight)
    (cl-block jreturn
        (setf l_basicColorFactory (BasicColorFactory.jm_getInstance_0))
        (setf l_buttonColor (slot-value l_basicColorFactory 'f_TRANSPARENT_GREY))
        (setf l_selectedButtonColor (slot-value l_basicColorFactory 'f_TRANSPARENT_RED))
        (setf l_width (jm_getMinimumWidth_0 l_item))
        (setf l_height (jm_getMinimumHeight_0 l_item))
        (setf l_adjustedBorder 3)
        (setf l_offset (JR.i32 (- (JR.i32 (+ (JR.lexicalField this 'f_halfBorder) l_adjustedBorder)))))
        (setf l_rectWidth (JR.i32 (- (JR.i32 (+ l_width (JR.lexicalField this 'f_border))) l_adjustedBorder)))
        (setf l_rectHeight (JR.i32 (- (JR.i32 (+ l_height (JR.lexicalField this 'f_border))) l_adjustedBorder)))
        (if (or (J2MEUtil.jm_isJ2ME_0) (J2MEUtil.jm_isHTML_0))
            (progn
            (setf (aref (JR.lexicalField this 'f_selectedAnimationArray) l_index) (RectangleAdjustedAnimation.jnew_5 l_rectWidth l_rectHeight l_offset l_offset l_selectedButtonColor)))
            (progn
            (setf (aref (JR.lexicalField this 'f_selectedAnimationArray) l_index) (RectangleFilledAdjustedAnimation.jnew_5 l_rectWidth l_rectHeight l_offset l_offset l_selectedButtonColor))))
        (setf l_adjustedBorder 4)
        (if (or (J2MEUtil.jm_isJ2ME_0) (J2MEUtil.jm_isHTML_0))
            (progn
            (setf (aref (JR.lexicalField this 'f_unSelectedAnimationArray) l_index) (RectangleAdjustedAnimation.jnew_5 l_rectWidth l_rectHeight l_offset l_offset l_buttonColor)))
            (progn
            (setf (aref (JR.lexicalField this 'f_unSelectedAnimationArray) l_index) (RectangleFilledAdjustedAnimation.jnew_5 l_rectWidth l_rectHeight l_offset l_offset l_buttonColor)))))))

    
(unless (fboundp 'jm_updateAll_2) (cl-defgeneric jm_updateAll_2 (this p1 p2)))
(cl-defmethod jm_updateAll_2 ((this CommandCurrentSelectionForm) l_graphics l_items)
  (let (l_index)
    (cl-block jreturn
        (progn
            (setf l_index (length l_items))
            (cl-block jbreak (while (>= (setf l_index (JR.i32 (- l_index 1))) 0)
                (cl-block jcontinue
            (jm_preMeasurement_1 (aref l_items l_index) l_graphics)
            (jm_updateAt_2 this l_index (aref l_items l_index)))))))))

    
(unless (fboundp 'jm_updateAt_2) (cl-defgeneric jm_updateAt_2 (this p1 p2)))
(cl-defmethod jm_updateAt_2 ((this CommandCurrentSelectionForm) l_index l_item)
  (let (l_basicColorFactory l_buttonColor l_selectedButtonColor l_width l_height l_adjustedBorder l_offset l_rectWidth l_rectHeight l_rectangleAdjustedAnimation)
    (cl-block jreturn
        (setf l_basicColorFactory (BasicColorFactory.jm_getInstance_0))
        (setf l_buttonColor (slot-value l_basicColorFactory 'f_TRANSPARENT_GREY))
        (setf l_selectedButtonColor (slot-value l_basicColorFactory 'f_TRANSPARENT_RED))
        (setf l_width (jm_getMinimumWidth_0 l_item))
        (setf l_height (jm_getMinimumHeight_0 l_item))
        (setf l_adjustedBorder 3)
        (setf l_offset (JR.i32 (- (JR.i32 (+ (JR.lexicalField this 'f_halfBorder) l_adjustedBorder)))))
        (setf l_rectWidth (JR.i32 (- (JR.i32 (+ l_width (JR.lexicalField this 'f_border))) l_adjustedBorder)))
        (setf l_rectHeight (JR.i32 (- (JR.i32 (+ l_height (JR.lexicalField this 'f_border))) l_adjustedBorder)))
        (if (or (J2MEUtil.jm_isJ2ME_0) (J2MEUtil.jm_isHTML_0))
            (progn
            (setf l_rectangleAdjustedAnimation (aref (JR.lexicalField this 'f_selectedAnimationArray) l_index))
            (jm_setWidth_1 l_rectangleAdjustedAnimation l_rectWidth)
            (jm_setHeight_1 l_rectangleAdjustedAnimation l_rectHeight)
            (jm_setOffsetX_1 l_rectangleAdjustedAnimation l_offset)
            (jm_setOffsetY_1 l_rectangleAdjustedAnimation l_offset)
            (jm_setBasicColorP_1 l_rectangleAdjustedAnimation l_selectedButtonColor))
            (progn
            (setf l_rectangleAdjustedAnimation (aref (JR.lexicalField this 'f_selectedAnimationArray) l_index))
            (jm_setWidth_1 l_rectangleAdjustedAnimation l_rectWidth)
            (jm_setHeight_1 l_rectangleAdjustedAnimation l_rectHeight)
            (jm_setOffsetX_1 l_rectangleAdjustedAnimation l_offset)
            (jm_setOffsetY_1 l_rectangleAdjustedAnimation l_offset)
            (jm_setBasicColorP_1 l_rectangleAdjustedAnimation l_selectedButtonColor)))
        (setf l_adjustedBorder 4)
        (if (or (J2MEUtil.jm_isJ2ME_0) (J2MEUtil.jm_isHTML_0))
            (progn
            (setf l_rectangleAdjustedAnimation (aref (JR.lexicalField this 'f_unSelectedAnimationArray) l_index))
            (jm_setWidth_1 l_rectangleAdjustedAnimation l_rectWidth)
            (jm_setHeight_1 l_rectangleAdjustedAnimation l_rectHeight)
            (jm_setOffsetX_1 l_rectangleAdjustedAnimation l_offset)
            (jm_setOffsetY_1 l_rectangleAdjustedAnimation l_offset)
            (jm_setBasicColorP_1 l_rectangleAdjustedAnimation l_buttonColor))
            (progn
            (setf l_rectangleAdjustedAnimation (aref (JR.lexicalField this 'f_unSelectedAnimationArray) l_index))
            (jm_setWidth_1 l_rectangleAdjustedAnimation l_rectWidth)
            (jm_setHeight_1 l_rectangleAdjustedAnimation l_rectHeight)
            (jm_setOffsetX_1 l_rectangleAdjustedAnimation l_offset)
            (jm_setOffsetY_1 l_rectangleAdjustedAnimation l_offset)
            (jm_setBasicColorP_1 l_rectangleAdjustedAnimation l_buttonColor))))))

    
(unless (fboundp 'jm_getSelectedCommand_0) (cl-defgeneric jm_getSelectedCommand_0 (this)))
(cl-defmethod jm_getSelectedCommand_0 ((this CommandCurrentSelectionForm))
  (let (l_index l_commandTextItem)
    (cl-block jreturn
        (setf l_index (JR.superCall (quote ScrollCurrentSelectionForm) (function jm_getSelectedIndex_0) this))
        (setf l_commandTextItem (jm_get_1 this l_index))
        (cl-return-from jreturn (jm_getCommand_0 l_commandTextItem)))))

    
(unless (fboundp 'jm_append_1) (cl-defgeneric jm_append_1 (this p1)))
(cl-defmethod jm_append_1 ((this CommandCurrentSelectionForm) l_item)
  (let (l_result)
    (cl-block jreturn
        (setf l_result (JR.superCall (quote ScrollCurrentSelectionForm) (function jm_append_1) this l_item))
        (jm_addAt_2 this l_result l_item)
        (cl-return-from jreturn l_result))))

    
(unless (fboundp 'jm_delete_1) (cl-defgeneric jm_delete_1 (this p1)))
(cl-defmethod jm_delete_1 ((this CommandCurrentSelectionForm) l_itemNum)
  (let ()
    (cl-block jreturn
        (JR.superCall (quote ScrollCurrentSelectionForm) (function jm_delete_1) this l_itemNum))))

    
(unless (fboundp 'jm_deleteAll_0) (cl-defgeneric jm_deleteAll_0 (this)))
(cl-defmethod jm_deleteAll_0 ((this CommandCurrentSelectionForm))
  (let ()
    (cl-block jreturn
        (jm_initAnimations_0 this)
        (JR.superCall (quote ScrollCurrentSelectionForm) (function jm_deleteAll_0) this))))

    
(unless (fboundp 'jm_insert_2) (cl-defgeneric jm_insert_2 (this p1 p2)))
(cl-defmethod jm_insert_2 ((this CommandCurrentSelectionForm) l_itemNum l_item)
  (let ()
    (cl-block jreturn
        (JR.superCall (quote ScrollCurrentSelectionForm) (function jm_insert_2) this l_itemNum l_item))))

    
(unless (fboundp 'jm_set_2) (cl-defgeneric jm_set_2 (this p1 p2)))
(cl-defmethod jm_set_2 ((this CommandCurrentSelectionForm) l_itemNum l_item)
  (let ()
    (cl-block jreturn
        (JR.superCall (quote ScrollCurrentSelectionForm) (function jm_set_2) this l_itemNum l_item))))

    
(unless (fboundp 'jm_paint_1) (cl-defgeneric jm_paint_1 (this p1)))
(cl-defmethod jm_paint_1 ((this CommandCurrentSelectionForm) l_graphics)
  (if (or (and l_graphics (with-no-warnings (cl-next-method-p)) (cl-find-class 'Graphics) (not (JR.instanceOf l_graphics 'Graphics)))) (cl-call-next-method)
  (let ()
    (cl-block jreturn
        (jm_process_1 (JR.lexicalField this 'f_myFontProcessor) l_graphics)
        (JR.superCall (quote ScrollCurrentSelectionForm) (function jm_paint_1) this l_graphics)))))

    
(unless (fboundp 'jm_paintItem_5) (cl-defgeneric jm_paintItem_5 (this p1 p2 p3 p4 p5)))
(cl-defmethod jm_paintItem_5 ((this CommandCurrentSelectionForm) l_graphics l_index l_item l_x l_y)
  (let ()
    (cl-block jreturn
        (jm_paintXY_3 (aref (JR.lexicalField this 'f_selectedAnimationArray) l_index) l_graphics l_x l_y)
        (cl-return-from jreturn (JR.superCall (quote ScrollCurrentSelectionForm) (function jm_paintItem_5) this l_graphics l_index l_item l_x l_y)))))

    
(unless (fboundp 'jm_paintUnselectedItem_5) (cl-defgeneric jm_paintUnselectedItem_5 (this p1 p2 p3 p4 p5)))
(cl-defmethod jm_paintUnselectedItem_5 ((this CommandCurrentSelectionForm) l_graphics l_index l_item l_x l_y)
  (let ()
    (cl-block jreturn
        (jm_paintXY_3 (aref (JR.lexicalField this 'f_unSelectedAnimationArray) l_index) l_graphics l_x l_y)
        (cl-return-from jreturn (JR.superCall (quote ScrollCurrentSelectionForm) (function jm_paintUnselectedItem_5) this l_graphics l_index l_item l_x l_y)))))
(JR.inheritStatics "CommandCurrentSelectionForm" "ScrollCurrentSelectionForm")
(JR.inheritStatics "CommandCurrentSelectionForm" "UpdateMyFontInterface")


(JR.classPackage "CommandCurrentSelectionForm" "org.allbinary.graphics.form")

