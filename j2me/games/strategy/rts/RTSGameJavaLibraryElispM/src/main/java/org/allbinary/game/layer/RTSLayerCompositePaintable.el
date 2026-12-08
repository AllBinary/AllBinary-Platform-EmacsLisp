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

(defclass RTSLayerCompositePaintable (Paintable)
  ((f_upgradeCost :initform nil)
   (f_downGradeCost :initform nil)
   (f_UPGRADE :initform nil)
   (f_DOWNGRADE :initform nil)
   (f_upgradableRTSLayerHudPaintable :initform nil)))

    
(defun RTSLayerCompositePaintable.jnew_1 (l_upgradableRTSLayerHudPaintable)
  (let ((this (make-instance 'RTSLayerCompositePaintable)))
    (RTSLayerCompositePaintable.jinit_1 this l_upgradableRTSLayerHudPaintable)
    this))

(defun RTSLayerCompositePaintable.jinit_1 (this l_upgradableRTSLayerHudPaintable)
  (JR.superInit "Paintable" 0 this)
    (setf (slot-value this 'f_upgradeCost) (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING))
    (setf (slot-value this 'f_downGradeCost) (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING))
    (setf (slot-value this 'f_UPGRADE) "Up: $")
    (setf (slot-value this 'f_DOWNGRADE) "Down: $-")
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_upgradableRTSLayerHudPaintable) l_upgradableRTSLayerHudPaintable)))
  this)

    
(unless (fboundp 'jm_update_1) (cl-defgeneric jm_update_1 (this p1)))
(cl-defmethod jm_update_1 ((this RTSLayerCompositePaintable) l_rtsLayer)
  (let ()
    (cl-block jreturn
        (if (jm_isUpgradeable_0 l_rtsLayer)
            (progn
            (jm_setUpgradeCost_1 this (jm_toString_0 (jm_appendint_1 (jm_append_1 (StringMaker.jnew_0) (JR.lexicalField this 'f_UPGRADE)) (JR.i32 (jm_getUpgradeCost_0 l_rtsLayer))))))
            (progn
            (jm_setUpgradeCost_1 this (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING))))
        (if (jm_isDowngradeable_0 l_rtsLayer)
            (progn
            (jm_setDownGradeCost_1 this (jm_toString_0 (jm_appendint_1 (jm_append_1 (StringMaker.jnew_0) (JR.lexicalField this 'f_DOWNGRADE)) (jm_getDowngradeCost_0 l_rtsLayer)))))
            (progn
            (jm_setDownGradeCost_1 this (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING)))))))

    
(unless (fboundp 'jm_paint_1) (cl-defgeneric jm_paint_1 (this p1)))
(cl-defmethod jm_paint_1 ((this RTSLayerCompositePaintable) l_graphics)
  (if (or (and l_graphics (with-no-warnings (cl-next-method-p)) (cl-find-class 'Graphics) (not (JR.instanceOf l_graphics 'Graphics)))) (cl-call-next-method)
  (let ()
    (cl-block jreturn
        (jm_drawString_4 l_graphics (jm_getDownGradeCost_0 this) (slot-value (JR.lexicalField this 'f_upgradableRTSLayerHudPaintable) 'f_textX) (slot-value (JR.lexicalField this 'f_upgradableRTSLayerHudPaintable) 'f_costY1) 0)
        (jm_drawString_4 l_graphics (jm_getUpgradeCost_0 this) (slot-value (JR.lexicalField this 'f_upgradableRTSLayerHudPaintable) 'f_textX) (slot-value (JR.lexicalField this 'f_upgradableRTSLayerHudPaintable) 'f_costY) 0)))))

    
(unless (fboundp 'jm_setUpgradeCost_1) (cl-defgeneric jm_setUpgradeCost_1 (this p1)))
(cl-defmethod jm_setUpgradeCost_1 ((this RTSLayerCompositePaintable) l_upgradeCost)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_upgradeCost) l_upgradeCost))))

    
(unless (fboundp 'jm_getUpgradeCost_0) (cl-defgeneric jm_getUpgradeCost_0 (this)))
(cl-defmethod jm_getUpgradeCost_0 ((this RTSLayerCompositePaintable))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_upgradeCost)))))

    
(unless (fboundp 'jm_setDownGradeCost_1) (cl-defgeneric jm_setDownGradeCost_1 (this p1)))
(cl-defmethod jm_setDownGradeCost_1 ((this RTSLayerCompositePaintable) l_downGradeCost)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_downGradeCost) l_downGradeCost))))

    
(unless (fboundp 'jm_getDownGradeCost_0) (cl-defgeneric jm_getDownGradeCost_0 (this)))
(cl-defmethod jm_getDownGradeCost_0 ((this RTSLayerCompositePaintable))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_downGradeCost)))))
(JR.inheritStatics "RTSLayerCompositePaintable" "Paintable")


(JR.classPackage "RTSLayerCompositePaintable" "org.allbinary.game.layer")

