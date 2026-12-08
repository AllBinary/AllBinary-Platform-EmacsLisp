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

(defclass RTSLayerHudPaintable (SelectionHudPaintable)
  ((f_weaponProperties :initform nil)
   (f_rtsLayer :initform nil)
   (f_costY :initform 0)
   (f_costY1 :initform 0)
   (f_fontHeight :initform 0)))

(JR.registerInterfaces (quote RTSLayerHudPaintable) (quote (UpdateMyFontInterface )))

(defvar RTSLayerHudPaintable.jcell_instance :jnone)
(defun RTSLayerHudPaintable.jstatic_instance ()
  (when (eq RTSLayerHudPaintable.jcell_instance :jnone) (setq RTSLayerHudPaintable.jcell_instance nil) (setq RTSLayerHudPaintable.jcell_instance (RTSLayerHudPaintable.jnew_0)))
  RTSLayerHudPaintable.jcell_instance)
(defun RTSLayerHudPaintable.jset_instance (value) (setq RTSLayerHudPaintable.jcell_instance value))
(gv-define-simple-setter RTSLayerHudPaintable.jstatic_instance RTSLayerHudPaintable.jset_instance)

    
(defun RTSLayerHudPaintable.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (RTSLayerHudPaintable.jstatic_instance)))))

    
(defun RTSLayerHudPaintable.jnew_0 ()
  (let ((this (make-instance 'RTSLayerHudPaintable)))
    (RTSLayerHudPaintable.jinit_0 this)
    this))

(defun RTSLayerHudPaintable.jinit_0 (this)
  (JR.superInit "SelectionHudPaintable" 0 this)
    (setf (slot-value this 'f_weaponProperties) (jm_getArrayInstance_0 (StringUtil.jm_getInstance_0)))
    (setf (slot-value this 'f_rtsLayer) (CollidableDestroyableDamageableLayer.jm_getNullInstance_0))
    
    
    
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_updateMeasurement_1) (cl-defgeneric jm_updateMeasurement_1 (this p1)))
(cl-defmethod jm_updateMeasurement_1 ((this RTSLayerHudPaintable) l_graphics)
  (if (or (and l_graphics (with-no-warnings (cl-next-method-p)) (cl-find-class 'Graphics) (not (JR.instanceOf l_graphics 'Graphics)))) (cl-call-next-method)
  (let (l_font)
    (cl-block jreturn
        (JR.superCall (quote SelectionHudPaintable) (function jm_updateMeasurement_1) this l_graphics)
        (setf l_font (jm_getFont_0 l_graphics))
        (setf (JR.lexicalField this 'f_fontHeight) (jm_getHeight_0 l_font))
        (setf (JR.lexicalField this 'f_costY1) (JR.i32 (+ (JR.lexicalField this 'f_y) (JR.i32 (* (JR.i32 (+ (length (JR.lexicalField this 'f_weaponProperties)) 1)) (JR.lexicalField this 'f_fontHeight))))))
        (if (not (AndroidUtil.jm_isAndroid_0))
            (progn
            (setf (JR.lexicalField this 'f_costY) (JR.lexicalField this 'f_costY1)))
            (progn
            (setf (JR.lexicalField this 'f_costY) (JR.i32 (+ (JR.lexicalField this 'f_y) (JR.i32 (* (JR.i32 (+ (length (JR.lexicalField this 'f_weaponProperties)) 2)) (JR.lexicalField this 'f_fontHeight))))))))))))

    
(unless (fboundp 'jm_updateSelectionInfo_0) (cl-defgeneric jm_updateSelectionInfo_0 (this)))
(cl-defmethod jm_updateSelectionInfo_0 ((this RTSLayerHudPaintable))
  (let (l_partInterface)
    (cl-block jreturn
        (jm_setName_1 this (jm_getName_0 (jm_getRtsLayer_0 this)))
        (setf l_partInterface (aref (jm_getPartInterfaceArray_0 (jm_getRtsLayer_0 this)) 0))
        (setf (JR.lexicalField this 'f_weaponProperties) (jm_toStringArray_0 (jm_getWeaponProperties_0 l_partInterface)))
        (setf (JR.lexicalField this 'f_myFontProcessor) (JR.lexicalField this 'f_updateMyFontProcessor)))))

    
(unless (fboundp 'jm_paint_1) (cl-defgeneric jm_paint_1 (this p1)))
(cl-defmethod jm_paint_1 ((this RTSLayerHudPaintable) l_graphics)
  (if (or (and l_graphics (with-no-warnings (cl-next-method-p)) (cl-find-class 'Graphics) (not (JR.instanceOf l_graphics 'Graphics)))) (cl-call-next-method)
  (let (l_size l_index)
    (cl-block jreturn
        (JR.superCall (quote SelectionHudPaintable) (function jm_paint_1) this l_graphics)
        (setf l_size (length (JR.lexicalField this 'f_weaponProperties)))
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index l_size)
                (cl-block jcontinue
            (jm_drawString_4 l_graphics (aref (JR.lexicalField this 'f_weaponProperties) l_index) (JR.lexicalField this 'f_textX) (JR.i32 (+ (JR.lexicalField this 'f_y) (JR.i32 (* (JR.i32 (+ l_index 1)) (JR.lexicalField this 'f_fontHeight))))) 0))
                (setf l_index (JR.i32 (+ l_index 1))))))))))

    
(unless (fboundp 'jm_setRtsLayer_1) (cl-defgeneric jm_setRtsLayer_1 (this p1)))
(cl-defmethod jm_setRtsLayer_1 ((this RTSLayerHudPaintable) l_rtsLayer)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_rtsLayer) l_rtsLayer))))

    
(unless (fboundp 'jm_getRtsLayer_0) (cl-defgeneric jm_getRtsLayer_0 (this)))
(cl-defmethod jm_getRtsLayer_0 ((this RTSLayerHudPaintable))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_rtsLayer)))))
(JR.inheritStatics "RTSLayerHudPaintable" "SelectionHudPaintable")
(JR.inheritStatics "RTSLayerHudPaintable" "UpdateMyFontInterface")


(JR.classPackage "RTSLayerHudPaintable" "org.allbinary.game.layer")

