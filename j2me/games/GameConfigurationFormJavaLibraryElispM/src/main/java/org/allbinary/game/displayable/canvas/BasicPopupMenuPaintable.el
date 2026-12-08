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
;;;; package org.allbinary.game.displayable.canvas

(defclass BasicPopupMenuPaintable (Paintable)
  ((f_basicSetColorUtil :initform nil)
   (f_drawStringUtil :initform nil)
   (f_label :initform nil)
   (f_foregroundBasicColor :initform nil)
   (f_myFontProcessor :initform nil)
   (f_rectangle :initform nil)
   (f_BORDER :initform 0)
   (f_heightOffset :initform 0)
   (f_offset :initform 0)
   (f_animationInterface :initform nil)))

(JR.registerInterfaces (quote BasicPopupMenuPaintable) (quote (UpdateMyFontInterface )))

(defvar BasicPopupMenuPaintable.jcell_NAME :jnone)
(defun BasicPopupMenuPaintable.jstatic_NAME ()
  (when (eq BasicPopupMenuPaintable.jcell_NAME :jnone) (setq BasicPopupMenuPaintable.jcell_NAME nil) (setq BasicPopupMenuPaintable.jcell_NAME "MENU"))
  BasicPopupMenuPaintable.jcell_NAME)
(defun BasicPopupMenuPaintable.jset_NAME (value) (setq BasicPopupMenuPaintable.jcell_NAME value))
(gv-define-simple-setter BasicPopupMenuPaintable.jstatic_NAME BasicPopupMenuPaintable.jset_NAME)

    
(defun BasicPopupMenuPaintable.jnew_3 (l_rectangle l_backgroundBasicColor l_foregroundBasicColor)
  (let ((this (make-instance 'BasicPopupMenuPaintable)))
    (BasicPopupMenuPaintable.jinit_3 this l_rectangle l_backgroundBasicColor l_foregroundBasicColor)
    this))

(defun BasicPopupMenuPaintable.jinit_3 (this l_rectangle l_backgroundBasicColor l_foregroundBasicColor)
  (JR.superInit "Paintable" 0 this)
    (setf (slot-value this 'f_basicSetColorUtil) (BasicColorSetUtil.jm_getInstance_0))
    (setf (slot-value this 'f_drawStringUtil) (DrawVerticalStringUtil.jm_getInstance_0))
    
    
    (setf (slot-value this 'f_myFontProcessor) (UpdateMyFontProcessor.jnew_1 this))
    
    
    
    
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_foregroundBasicColor) l_foregroundBasicColor)
        (setf (JR.lexicalField this 'f_label) (BasicPopupMenuPaintable.jstatic_NAME))
        (setf (JR.lexicalField this 'f_rectangle) l_rectangle)
        (if (or (J2MEUtil.jm_isJ2ME_0) (J2MEUtil.jm_isHTML_0))
            (progn
            (setf (JR.lexicalField this 'f_animationInterface) (jm_getInstance_1 (NullAnimationFactory.jm_getFactoryInstance_0) 0)))
            (progn
            (setf (JR.lexicalField this 'f_animationInterface) (RectangleFilledAnimation.jnew_3 (jm_getWidth_0 (JR.lexicalField this 'f_rectangle)) (jm_getHeight_0 (JR.lexicalField this 'f_rectangle)) (slot-value (BasicColorFactory.jm_getInstance_0) 'f_TRANSPARENT_GREY)))))
        (jm_init_1 this l_rectangle)))
  this)

    
(unless (fboundp 'jm_updateMeasurement_1) (cl-defgeneric jm_updateMeasurement_1 (this p1)))
(cl-defmethod jm_updateMeasurement_1 ((this BasicPopupMenuPaintable) l_graphics)
  (let (l_font l_features l_isOpenGL l_BORDER)
    (cl-block jreturn
        (setf l_font (jm_getFont_0 l_graphics))
        (setf l_features (Features.jm_getInstance_0))
        (setf l_isOpenGL (jm_isDefault_1 l_features (slot-value (OpenGLFeatureFactory.jm_getInstance_0) 'f_OPENGL)))
        (jm_updateMeasurement_2 (JR.lexicalField this 'f_drawStringUtil) l_graphics (JR.lexicalField this 'f_label))
        (setf l_BORDER 0)
        (if (or (J2MEUtil.jm_isHTML_0) l_isOpenGL)
            (progn
            (setf l_BORDER (JR.idiv (MyFontProcessor.jm_defaultCharWidth_1 l_font) 2)))
            (if (or (or (AndroidUtil.jm_isAndroid_0) (J2MEUtil.jm_isJ2SE_0)) (SWTUtil.jstatic_isSWT))
            (progn
            (setf l_BORDER (MyFontProcessor.jm_defaultCharWidth_1 l_font)))
            (progn
            (setf l_BORDER (JR.i32 (* (MyFontProcessor.jm_defaultCharWidth_1 l_font) 2))))))
        (setf (JR.lexicalField this 'f_BORDER) l_BORDER)
        (setf (JR.lexicalField this 'f_heightOffset) (JR.i32 (- (jm_getHeight_0 (JR.lexicalField this 'f_rectangle)) (JR.i32 (* (jm_getHeight_0 l_font) (jm_length_0 (BasicPopupMenuPaintable.jstatic_NAME)))))))
        (if (jm_isAnyThreed_0 (OpenGLFeatureUtil.jm_getInstance_0))
            (progn
            (setf (JR.lexicalField this 'f_heightOffset) (JR.i32 (- (JR.lexicalField this 'f_heightOffset) (JR.i32 (+ (jm_getHeight_0 l_font) 2)))))
            (if (AndroidUtil.jm_isAndroid_0)
                (progn
                (setf (JR.lexicalField this 'f_heightOffset) (jm_getHeight_0 l_font)))
                (progn
                (setf (JR.lexicalField this 'f_heightOffset) (JR.i32 (- (JR.lexicalField this 'f_heightOffset) (JR.i32 (+ (jm_getHeight_0 l_font) 2)))))))))
        (setf (JR.lexicalField this 'f_offset) (JR.i32 (+ (ash (JR.lexicalField this 'f_heightOffset) (- (logand 1 31))) (if (jm_isJOGL_0 (SWTJOGLProcessor.jm_getInstance_0)) 4 0))))
        (setf (JR.lexicalField this 'f_myFontProcessor) (MyFontProcessor.jm_getInstance_0)))))

    
(unless (fboundp 'jm_init_1) (cl-defgeneric jm_init_1 (this p1)))
(cl-defmethod jm_init_1 ((this BasicPopupMenuPaintable) l_rectangle)
  (let (l_width l_height l_rectangleFilledAnimation)
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_rectangle) l_rectangle)
        (setf l_width (jm_getWidth_0 (JR.lexicalField this 'f_rectangle)))
        (setf l_height (jm_getHeight_0 (JR.lexicalField this 'f_rectangle)))
        (if (or (J2MEUtil.jm_isJ2ME_0) (J2MEUtil.jm_isHTML_0))
            (progn
            nil)
            (progn
            (setf l_rectangleFilledAnimation (JR.lexicalField this 'f_animationInterface))
            (jm_setWidth_1 l_rectangleFilledAnimation l_width)
            (jm_setHeight_1 l_rectangleFilledAnimation l_height))))))

    
(unless (fboundp 'jm_paint_1) (cl-defgeneric jm_paint_1 (this p1)))
(cl-defmethod jm_paint_1 ((this BasicPopupMenuPaintable) l_graphics)
  (if (or (and l_graphics (with-no-warnings (cl-next-method-p)) (cl-find-class 'Graphics) (not (JR.instanceOf l_graphics 'Graphics)))) (cl-call-next-method)
  (let (l_point l_x l_y l_width l_height)
    (cl-block jreturn
        (jm_process_1 (JR.lexicalField this 'f_myFontProcessor) l_graphics)
        (setf l_point (jm_getPoint_0 (JR.lexicalField this 'f_rectangle)))
        (setf l_x (jm_getX_0 l_point))
        (setf l_y (jm_getY_0 l_point))
        (setf l_width (jm_getWidth_0 (JR.lexicalField this 'f_rectangle)))
        (setf l_height (jm_getHeight_0 (JR.lexicalField this 'f_rectangle)))
        (jm_paintXY_3 (JR.lexicalField this 'f_animationInterface) l_graphics l_x l_y)
        (jm_setBasicColorP_2 (JR.lexicalField this 'f_basicSetColorUtil) l_graphics (JR.lexicalField this 'f_foregroundBasicColor))
        (jm_paintVerticle_5 (JR.lexicalField this 'f_drawStringUtil) l_graphics (JR.lexicalField this 'f_label) (JR.i32 (+ l_x (JR.lexicalField this 'f_BORDER))) (JR.i32 (+ l_y (JR.lexicalField this 'f_offset))) 0)
        (jm_drawRect_4 l_graphics l_x l_y l_width l_height)))))
(JR.inheritStatics "BasicPopupMenuPaintable" "Paintable")
(JR.inheritStatics "BasicPopupMenuPaintable" "UpdateMyFontInterface")


(JR.classPackage "BasicPopupMenuPaintable" "org.allbinary.game.displayable.canvas")

