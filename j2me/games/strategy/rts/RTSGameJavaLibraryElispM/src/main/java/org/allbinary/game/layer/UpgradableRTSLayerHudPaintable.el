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

(defclass UpgradableRTSLayerHudPaintable (SelectionHudPaintable)
  ((f_PERCENT :initform nil)
   (f_rtsLayer :initform nil)
   (f_costY :initform 0)
   (f_costY1 :initform 0)
   (f_percentCompleteX2 :initform 0)
   (f_rtsLayerCompositePaintableLateInit :initform nil)
   (f_charHeight :initform 0)
   (f_charWidth :initform 0)
   (f_percentComplete :initform 0)
   (f_percentCompleteX :initform 0)
   (f_percentCompleteArray :initform nil)
   (f_currentTotalDigits :initform 0)))

(defvar UpgradableRTSLayerHudPaintable.jcell_instance :jnone)
(defun UpgradableRTSLayerHudPaintable.jstatic_instance ()
  (when (eq UpgradableRTSLayerHudPaintable.jcell_instance :jnone) (setq UpgradableRTSLayerHudPaintable.jcell_instance nil) (setq UpgradableRTSLayerHudPaintable.jcell_instance (UpgradableRTSLayerHudPaintable.jnew_0)))
  UpgradableRTSLayerHudPaintable.jcell_instance)
(defun UpgradableRTSLayerHudPaintable.jset_instance (value) (setq UpgradableRTSLayerHudPaintable.jcell_instance value))
(gv-define-simple-setter UpgradableRTSLayerHudPaintable.jstatic_instance UpgradableRTSLayerHudPaintable.jset_instance)

    
(defun UpgradableRTSLayerHudPaintable.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (UpgradableRTSLayerHudPaintable.jstatic_instance)))))

    
(defun UpgradableRTSLayerHudPaintable.jnew_0 ()
  (let ((this (make-instance 'UpgradableRTSLayerHudPaintable)))
    (UpgradableRTSLayerHudPaintable.jinit_0 this)
    this))

(defun UpgradableRTSLayerHudPaintable.jinit_0 (this)
  (JR.superInit "SelectionHudPaintable" 0 this)
    (setf (slot-value this 'f_PERCENT) "%")
    (setf (slot-value this 'f_rtsLayer) (CollidableDestroyableDamageableLayer.jm_getNullInstance_0))
    
    
    
    
    
    
    
    
    (setf (slot-value this 'f_percentCompleteArray) (jm_getZeroCharArray_0 (CharArrayFactory.jm_getInstance_0)))
    
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_updateMeasurement_1) (cl-defgeneric jm_updateMeasurement_1 (this p1)))
(cl-defmethod jm_updateMeasurement_1 ((this UpgradableRTSLayerHudPaintable) l_graphics)
  (if (or (and l_graphics (with-no-warnings (cl-next-method-p)) (cl-find-class 'Graphics) (not (JR.instanceOf l_graphics 'Graphics)))) (cl-call-next-method)
  (let (l_font)
    (cl-block jreturn
        (JR.superCall (quote SelectionHudPaintable) (function jm_updateMeasurement_1) this l_graphics)
        (setf l_font (jm_getFont_0 l_graphics))
        (setf (JR.lexicalField this 'f_charHeight) (jm_getHeight_0 l_font))
        (setf (JR.lexicalField this 'f_charWidth) (MyFontProcessor.jm_defaultCharWidth_1 l_font))))))

    
(unless (fboundp 'jm_update_0) (cl-defgeneric jm_update_0 (this)))
(cl-defmethod jm_update_0 ((this UpgradableRTSLayerHudPaintable))
  (let (l_commonButtons l_displayInfoSingleton)
    (cl-block jreturn
        (JR.superCall (quote SelectionHudPaintable) (function jm_update_0) this)
        (setf l_commonButtons (CommonButtons.jm_getInstance_0))
        (setf (JR.lexicalField this 'f_costY) (JR.i32 (+ (JR.lexicalField this 'f_y) (slot-value l_commonButtons 'f_STANDARD_BUTTON_SIZE))))
        (setf (JR.lexicalField this 'f_costY1) (JR.i32 (- (JR.i32 (+ (JR.lexicalField this 'f_y) (slot-value l_commonButtons 'f_STANDARD_BUTTON_SIZE))) (JR.lexicalField this 'f_charHeight))))
        (setf (JR.lexicalField this 'f_percentCompleteX2) (JR.i32 (- (JR.i32 (+ (JR.lexicalField this 'f_imageX) (slot-value l_commonButtons 'f_STANDARD_BUTTON_SIZE))) (JR.lexicalField this 'f_charWidth))))
        (setf l_displayInfoSingleton (DisplayInfoSingleton.jm_getInstance_0))
        (if (> (jm_getLastWidth_0 l_displayInfoSingleton) 320)
            (progn
            (setf (JR.lexicalField this 'f_rtsLayerCompositePaintableLateInit) (UpgradableWideRTSLayerPaintable.jnew_1 this)))
            (progn
            (setf (JR.lexicalField this 'f_rtsLayerCompositePaintableLateInit) (RTSLayerCompositePaintable.jnew_1 this)))))))

    
(unless (fboundp 'jm_updateSelectionInfo_0) (cl-defgeneric jm_updateSelectionInfo_0 (this)))
(cl-defmethod jm_updateSelectionInfo_0 ((this UpgradableRTSLayerHudPaintable))
  (let (l_rtsLayer)
    (cl-block jreturn
        (setf l_rtsLayer (jm_getRtsLayer_0 this))
        (jm_update_1 (JR.lexicalField this 'f_rtsLayerCompositePaintableLateInit) l_rtsLayer)
        (jm_setAnimationInterface_1 this (jm_getVerticleBuildAnimationInterface_0 l_rtsLayer))
        (jm_setName_1 this (jm_getName_0 l_rtsLayer)))))

    
(unless (fboundp 'jm_updateInfo_0) (cl-defgeneric jm_updateInfo_0 (this)))
(cl-defmethod jm_updateInfo_0 ((this UpgradableRTSLayerHudPaintable))
  (let (l_rtsLayer)
    (cl-block jreturn
        (setf l_rtsLayer (jm_getRtsLayer_0 this))
        (setf (JR.lexicalField this 'f_percentComplete) (jm_getPercentComplete_0 l_rtsLayer))
        (if (< (JR.lexicalField this 'f_percentComplete) 10)
            (progn
            (setf (JR.lexicalField this 'f_percentCompleteX) 32))
            (if (< (JR.lexicalField this 'f_percentComplete) 100)
            (progn
            (setf (JR.lexicalField this 'f_percentCompleteX) 24))
            (progn
            (setf (JR.lexicalField this 'f_percentCompleteX) 16))))
        (setf (JR.lexicalField this 'f_percentCompleteArray) (jm_getCharArray_1 (jm_getPrimitiveLongUtil_0 this) (JR.lexicalField this 'f_percentComplete)))
        (setf (JR.lexicalField this 'f_currentTotalDigits) (jm_getCurrentTotalDigits_0 (jm_getPrimitiveLongUtil_0 this))))))

    
(unless (fboundp 'jm_paint_1) (cl-defgeneric jm_paint_1 (this p1)))
(cl-defmethod jm_paint_1 ((this UpgradableRTSLayerHudPaintable) l_graphics)
  (if (or (and l_graphics (with-no-warnings (cl-next-method-p)) (cl-find-class 'Graphics) (not (JR.instanceOf l_graphics 'Graphics)))) (cl-call-next-method)
  (let ()
    (cl-block jreturn
        (JR.superCall (quote SelectionHudPaintable) (function jm_paint_1) this l_graphics)
        (jm_paint_1 (JR.lexicalField this 'f_rtsLayerCompositePaintableLateInit) l_graphics)
        (jm_drawChars_6 l_graphics (JR.lexicalField this 'f_percentCompleteArray) 0 (JR.lexicalField this 'f_currentTotalDigits) (JR.i32 (+ (JR.lexicalField this 'f_imageX) (JR.lexicalField this 'f_percentCompleteX))) (JR.lexicalField this 'f_costY) 0)
        (jm_drawString_4 l_graphics (JR.lexicalField this 'f_PERCENT) (JR.lexicalField this 'f_percentCompleteX2) (JR.lexicalField this 'f_costY) 0)
        (jm_paintXY_3 (jm_getAnimationInterface_0 this) l_graphics (JR.lexicalField this 'f_imageX) (JR.lexicalField this 'f_y))))))

    
(unless (fboundp 'jm_setRtsLayer_1) (cl-defgeneric jm_setRtsLayer_1 (this p1)))
(cl-defmethod jm_setRtsLayer_1 ((this UpgradableRTSLayerHudPaintable) l_rtsLayer)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_rtsLayer) l_rtsLayer))))

    
(unless (fboundp 'jm_getRtsLayer_0) (cl-defgeneric jm_getRtsLayer_0 (this)))
(cl-defmethod jm_getRtsLayer_0 ((this UpgradableRTSLayerHudPaintable))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_rtsLayer)))))
(JR.inheritStatics "UpgradableRTSLayerHudPaintable" "SelectionHudPaintable")


(JR.classPackage "UpgradableRTSLayerHudPaintable" "org.allbinary.game.layer")

