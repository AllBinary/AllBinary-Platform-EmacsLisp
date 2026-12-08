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

(defclass RTSLayerInfoPaintable (InitUpdatePaintable)
  ((f_initUpdatePaintable :initform nil)))

    
(defun RTSLayerInfoPaintable.jnew_0 ()
  (let ((this (make-instance 'RTSLayerInfoPaintable)))
    (RTSLayerInfoPaintable.jinit_0 this)
    this))

(defun RTSLayerInfoPaintable.jinit_0 (this)
  (JR.superInit "InitUpdatePaintable" 0 this)
    (setf (slot-value this 'f_initUpdatePaintable) (NullInitUpdatePaintable.jm_getInstance_0))
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_update_0) (cl-defgeneric jm_update_0 (this)))
(cl-defmethod jm_update_0 ((this RTSLayerInfoPaintable))
  (let ()
    (cl-block jreturn
        (jm_update_0 (JR.lexicalField this 'f_initUpdatePaintable)))))

    
(unless (fboundp 'jm_paint_1) (cl-defgeneric jm_paint_1 (this p1)))
(cl-defmethod jm_paint_1 ((this RTSLayerInfoPaintable) l_graphics)
  (let ()
    (cl-block jreturn
        (jm_paint_1 (JR.lexicalField this 'f_initUpdatePaintable) l_graphics))))

    
(unless (fboundp 'jm_updateRTSLayerInfoInit_1) (cl-defgeneric jm_updateRTSLayerInfoInit_1 (this p1)))
(cl-defmethod jm_updateRTSLayerInfoInit_1 ((this RTSLayerInfoPaintable) l_hudPaintable)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_initUpdatePaintable) l_hudPaintable))))

    
(unless (fboundp 'jm_updateRTSLayerInfoSelection_1) (cl-defgeneric jm_updateRTSLayerInfoSelection_1 (this p1)))
(cl-defmethod jm_updateRTSLayerInfoSelection_1 ((this RTSLayerInfoPaintable) l_hudPaintable)
  (let ()
    (cl-block jreturn
        (jm_updateSelectionInfo_0 l_hudPaintable)
        (setf (JR.lexicalField this 'f_initUpdatePaintable) l_hudPaintable))))
(JR.inheritStatics "RTSLayerInfoPaintable" "InitUpdatePaintable")


(JR.classPackage "RTSLayerInfoPaintable" "org.allbinary.game.layer")

