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

(defclass UpgradableWideRTSLayerPaintable (RTSLayerCompositePaintable)
  ((f_cost :initform nil)))

    
(defun UpgradableWideRTSLayerPaintable.jnew_1 (l_upgradableRTSLayerHudPaintable)
  (let ((this (make-instance 'UpgradableWideRTSLayerPaintable)))
    (UpgradableWideRTSLayerPaintable.jinit_1 this l_upgradableRTSLayerHudPaintable)
    this))

(defun UpgradableWideRTSLayerPaintable.jinit_1 (this l_upgradableRTSLayerHudPaintable)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "RTSLayerCompositePaintable" 1 this l_upgradableRTSLayerHudPaintable)
    (setf (slot-value this 'f_cost) (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING)) nil)))
  this)

    
(unless (fboundp 'jm_update_1) (cl-defgeneric jm_update_1 (this p1)))
(cl-defmethod jm_update_1 ((this UpgradableWideRTSLayerPaintable) l_rtsLayer)
  (if (or (and l_rtsLayer (with-no-warnings (cl-next-method-p)) (cl-find-class 'RTSLayer) (not (JR.instanceOf l_rtsLayer 'RTSLayer)))) (cl-call-next-method)
  (let ()
    (cl-block jreturn
        (JR.superCall (quote RTSLayerCompositePaintable) (function jm_update_1) this l_rtsLayer)
        (jm_setCost_1 this (jm_toString_0 (jm_append_1 (jm_append_1 (jm_append_1 (StringMaker.jnew_0) (jm_getUpgradeCost_0 this)) (slot-value (CommonSeps.jm_getInstance_0) 'f_SPACE)) (jm_getDownGradeCost_0 this))))))))

    
(unless (fboundp 'jm_paint_1) (cl-defgeneric jm_paint_1 (this p1)))
(cl-defmethod jm_paint_1 ((this UpgradableWideRTSLayerPaintable) l_graphics)
  (if (or (and l_graphics (with-no-warnings (cl-next-method-p)) (cl-find-class 'Graphics) (not (JR.instanceOf l_graphics 'Graphics)))) (cl-call-next-method)
  (let ()
    (cl-block jreturn
        (jm_drawString_4 l_graphics (jm_getCost_0 this) (slot-value (JR.lexicalField this 'f_upgradableRTSLayerHudPaintable) 'f_textX) (slot-value (JR.lexicalField this 'f_upgradableRTSLayerHudPaintable) 'f_costY) 0)))))

    
(unless (fboundp 'jm_setCost_1) (cl-defgeneric jm_setCost_1 (this p1)))
(cl-defmethod jm_setCost_1 ((this UpgradableWideRTSLayerPaintable) l_cost)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_cost) l_cost))))

    
(unless (fboundp 'jm_getCost_0) (cl-defgeneric jm_getCost_0 (this)))
(cl-defmethod jm_getCost_0 ((this UpgradableWideRTSLayerPaintable))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_cost)))))
(JR.inheritStatics "UpgradableWideRTSLayerPaintable" "RTSLayerCompositePaintable")


(JR.classPackage "UpgradableWideRTSLayerPaintable" "org.allbinary.game.layer")

