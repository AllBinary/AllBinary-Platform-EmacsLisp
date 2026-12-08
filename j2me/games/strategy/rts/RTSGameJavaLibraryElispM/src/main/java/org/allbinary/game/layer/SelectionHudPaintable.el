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

(defclass SelectionHudPaintable (InitUpdatePaintable)
  ((f_y :initform 0)
   (f_primitiveLongUtil :initform nil)
   (f_updateMyFontProcessor :initform nil)
   (f_myFontProcessor :initform nil)
   (f_x :initform 0)
   (f_textX :initform 0)
   (f_imageX :initform 0)
   (f_basicColor :initform nil)
   (f_color :initform 0)
   (f_width :initform 0)
   (f_height :initform 0)
   (f_name :initform nil)
   (f_animationInterface :initform nil)
   (f_backgroundColor :initform 0)))

(JR.registerInterfaces (quote SelectionHudPaintable) (quote (UpdateMyFontInterface )))

    
(defun SelectionHudPaintable.jnew_0 ()
  (let ((this (make-instance 'SelectionHudPaintable)))
    (SelectionHudPaintable.jinit_0 this)
    this))

(defun SelectionHudPaintable.jinit_0 (this)
  (JR.superInit "InitUpdatePaintable" 0 this)
    (setf (slot-value this 'f_y) (JR.i32 (+ (slot-value (CommonButtons.jm_getInstance_0) 'f_STANDARD_BUTTON_SIZE) 17)))
    
    (setf (slot-value this 'f_updateMyFontProcessor) (UpdateMyFontProcessor.jnew_1 this))
    (setf (slot-value this 'f_myFontProcessor) (JR.lexicalField this 'f_updateMyFontProcessor))
    
    
    
    (setf (slot-value this 'f_basicColor) (slot-value (BasicColorFactory.jm_getInstance_0) 'f_BLACK))
    
    
    
    (setf (slot-value this 'f_name) (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING))
    (setf (slot-value this 'f_animationInterface) (jm_getInstance_1 (NullAnimationFactory.jm_getFactoryInstance_0) 0))
    (setf (slot-value this 'f_backgroundColor) (jm_intValue_0 (slot-value (BasicColorFactory.jm_getInstance_0) 'f_GREY)))
  (let ()
    (cl-block jreturn
        (jm_update_0 this)
        (setf (JR.lexicalField this 'f_primitiveLongUtil) (PrimitiveLongUtil.jm_createPowerOfTen_1 10000))))
  this)

    
(unless (fboundp 'jm_updateMeasurement_1) (cl-defgeneric jm_updateMeasurement_1 (this p1)))
(cl-defmethod jm_updateMeasurement_1 ((this SelectionHudPaintable) l_graphics)
  (let (l_commonButtons l_font)
    (cl-block jreturn
        (setf l_commonButtons (CommonButtons.jm_getInstance_0))
        (setf l_font (jm_getFont_0 l_graphics))
        (jm_setHeight_1 this (JR.i32 (+ (slot-value l_commonButtons 'f_STANDARD_BUTTON_SIZE) (jm_getHeight_0 l_font))))
        (setf (JR.lexicalField this 'f_myFontProcessor) (MyFontProcessor.jm_getInstance_0)))))

    
(unless (fboundp 'jm_update_0) (cl-defgeneric jm_update_0 (this)))
(cl-defmethod jm_update_0 ((this SelectionHudPaintable))
  (let (l_commonButtons l_touchButtonLocationHelper l_displayInfoSingleton)
    (cl-block jreturn
        (setf l_commonButtons (CommonButtons.jm_getInstance_0))
        (setf l_touchButtonLocationHelper (TouchButtonLocationHelper.jnew_0))
        (setf l_displayInfoSingleton (DisplayInfoSingleton.jm_getInstance_0))
        (setf (JR.lexicalField this 'f_x) (JR.i32 (+ (slot-value l_commonButtons 'f_STANDARD_BUTTON_SIZE) (jm_getColumnsRemainderHalf_0 l_touchButtonLocationHelper))))
        (setf (JR.lexicalField this 'f_textX) (JR.i32 (+ (jm_getX_0 this) 4)))
        (setf (JR.lexicalField this 'f_width) (JR.i32 (- (jm_getLastWidth_0 l_displayInfoSingleton) (JR.i32 (* (jm_getX_0 this) 2)))))
        (setf (JR.lexicalField this 'f_imageX) (JR.i32 (- (JR.i32 (+ (jm_getWidth_0 this) (jm_getColumnsRemainderHalf_0 l_touchButtonLocationHelper))) 10)))
        (setf (JR.lexicalField this 'f_myFontProcessor) (JR.lexicalField this 'f_updateMyFontProcessor)))))

    
(unless (fboundp 'jm_updateSelectionInfo_0) (cl-defgeneric jm_updateSelectionInfo_0 (this)))
(cl-defmethod jm_updateSelectionInfo_0 ((this SelectionHudPaintable))
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_updateInfo_0) (cl-defgeneric jm_updateInfo_0 (this)))
(cl-defmethod jm_updateInfo_0 ((this SelectionHudPaintable))
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_getPrimitiveLongUtil_0) (cl-defgeneric jm_getPrimitiveLongUtil_0 (this)))
(cl-defmethod jm_getPrimitiveLongUtil_0 ((this SelectionHudPaintable))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_primitiveLongUtil)))))

    
(unless (fboundp 'jm_setAnimationInterface_1) (cl-defgeneric jm_setAnimationInterface_1 (this p1)))
(cl-defmethod jm_setAnimationInterface_1 ((this SelectionHudPaintable) l_animationInterface)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_animationInterface) l_animationInterface))))

    
(unless (fboundp 'jm_getAnimationInterface_0) (cl-defgeneric jm_getAnimationInterface_0 (this)))
(cl-defmethod jm_getAnimationInterface_0 ((this SelectionHudPaintable))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_animationInterface)))))

    
(unless (fboundp 'jm_setName_1) (cl-defgeneric jm_setName_1 (this p1)))
(cl-defmethod jm_setName_1 ((this SelectionHudPaintable) l_name)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_name) l_name))))

    
(unless (fboundp 'jm_getName_0) (cl-defgeneric jm_getName_0 (this)))
(cl-defmethod jm_getName_0 ((this SelectionHudPaintable))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_name)))))

    
(unless (fboundp 'jm_setBasicColorP_1) (cl-defgeneric jm_setBasicColorP_1 (this p1)))
(cl-defmethod jm_setBasicColorP_1 ((this SelectionHudPaintable) l_basicColor)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_basicColor) l_basicColor)
        (jm_setColor_1 this (jm_intValue_0 l_basicColor)))))

    
(unless (fboundp 'jm_getBasicColorP_0) (cl-defgeneric jm_getBasicColorP_0 (this)))
(cl-defmethod jm_getBasicColorP_0 ((this SelectionHudPaintable))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_basicColor)))))

    
(unless (fboundp 'jm_setColor_1) (cl-defgeneric jm_setColor_1 (this p1)))
(cl-defmethod jm_setColor_1 ((this SelectionHudPaintable) l_color)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_color) l_color))))

    
(unless (fboundp 'jm_getColor_0) (cl-defgeneric jm_getColor_0 (this)))
(cl-defmethod jm_getColor_0 ((this SelectionHudPaintable))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_color)))))

    
(unless (fboundp 'jm_getWidth_0) (cl-defgeneric jm_getWidth_0 (this)))
(cl-defmethod jm_getWidth_0 ((this SelectionHudPaintable))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_width)))))

    
(unless (fboundp 'jm_setHeight_1) (cl-defgeneric jm_setHeight_1 (this p1)))
(cl-defmethod jm_setHeight_1 ((this SelectionHudPaintable) l_height)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_height) l_height))))

    
(unless (fboundp 'jm_getHeight_0) (cl-defgeneric jm_getHeight_0 (this)))
(cl-defmethod jm_getHeight_0 ((this SelectionHudPaintable))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_height)))))

    
(unless (fboundp 'jm_getX_0) (cl-defgeneric jm_getX_0 (this)))
(cl-defmethod jm_getX_0 ((this SelectionHudPaintable))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_x)))))

    
(unless (fboundp 'jm_paint_1) (cl-defgeneric jm_paint_1 (this p1)))
(cl-defmethod jm_paint_1 ((this SelectionHudPaintable) l_graphics)
  (let ()
    (cl-block jreturn
        (jm_process_1 (JR.lexicalField this 'f_myFontProcessor) l_graphics)
        (jm_setColor_1 l_graphics (JR.lexicalField this 'f_backgroundColor))
        (jm_drawRect_4 l_graphics (jm_getX_0 this) (JR.lexicalField this 'f_y) (jm_getWidth_0 this) (jm_getHeight_0 this))
        (jm_setColor_1 l_graphics (jm_getColor_0 this))
        (jm_drawString_4 l_graphics (jm_getName_0 this) (JR.lexicalField this 'f_textX) (JR.lexicalField this 'f_y) 0))))
(JR.inheritStatics "SelectionHudPaintable" "InitUpdatePaintable")
(JR.inheritStatics "SelectionHudPaintable" "UpdateMyFontInterface")


(JR.classPackage "SelectionHudPaintable" "org.allbinary.game.layer")

