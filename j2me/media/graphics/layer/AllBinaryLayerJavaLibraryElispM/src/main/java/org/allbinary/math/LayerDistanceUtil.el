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
;;;; package org.allbinary.math

(defclass LayerDistanceUtil (JObject)
  ((f_mathUtil :initform nil)))

(defvar LayerDistanceUtil.jcell_instance :jnone)
(defun LayerDistanceUtil.jstatic_instance ()
  (when (eq LayerDistanceUtil.jcell_instance :jnone) (setq LayerDistanceUtil.jcell_instance nil) (setq LayerDistanceUtil.jcell_instance (LayerDistanceUtil.jnew_0)))
  LayerDistanceUtil.jcell_instance)
(defun LayerDistanceUtil.jset_instance (value) (setq LayerDistanceUtil.jcell_instance value))
(gv-define-simple-setter LayerDistanceUtil.jstatic_instance LayerDistanceUtil.jset_instance)

(defun LayerDistanceUtil.jnew_0 ()
  (let ((this (make-instance 'LayerDistanceUtil)))
    (LayerDistanceUtil.jinit_0 this)
    this))

(defun LayerDistanceUtil.jinit_0 (this)
    (setf (slot-value this 'f_mathUtil) (MathUtil.jm_getInstance_0))
  this)

    
(defun LayerDistanceUtil.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (LayerDistanceUtil.jstatic_instance)))))

    
(unless (fboundp 'jm_getDistance_2) (cl-defgeneric jm_getDistance_2 (this p1 p2)))
(cl-defmethod jm_getDistance_2 ((this LayerDistanceUtil) l_layerInterface l_layerInterface2)
  (let (l_dx l_dy)
    (cl-block jreturn
        (setf l_dx (JR.i32 (- (JR.i32 (+ (jm_getXP_0 l_layerInterface) (jm_getHalfWidth_0 l_layerInterface))) (JR.i32 (+ (jm_getXP_0 l_layerInterface2) (jm_getHalfWidth_0 l_layerInterface2))))))
        (setf l_dy (JR.i32 (- (JR.i32 (+ (jm_getYP_0 l_layerInterface) (jm_getHalfHeight_0 l_layerInterface))) (JR.i32 (+ (jm_getYP_0 l_layerInterface2) (jm_getHalfHeight_0 l_layerInterface2))))))
        (cl-return-from jreturn (jm_sqrt_1 (JR.lexicalField this 'f_mathUtil) (JR.i32 (+ (JR.i32 (* l_dx l_dx)) (JR.i32 (* l_dy l_dy)))))))))

    
(unless (fboundp 'jm_getDistance3D_2) (cl-defgeneric jm_getDistance3D_2 (this p1 p2)))
(cl-defmethod jm_getDistance3D_2 ((this LayerDistanceUtil) l_layerInterface l_layerInterface2)
  (let (l_dx l_dy l_dz)
    (cl-block jreturn
        (setf l_dx (JR.i32 (- (JR.i32 (+ (jm_getXP_0 l_layerInterface) (jm_getHalfWidth_0 l_layerInterface))) (JR.i32 (+ (jm_getXP_0 l_layerInterface2) (jm_getHalfWidth_0 l_layerInterface2))))))
        (setf l_dy (JR.i32 (- (JR.i32 (+ (jm_getYP_0 l_layerInterface) (jm_getHalfHeight_0 l_layerInterface))) (JR.i32 (+ (jm_getYP_0 l_layerInterface2) (jm_getHalfHeight_0 l_layerInterface2))))))
        (setf l_dz (JR.i32 (- (JR.i32 (+ (jm_getZP_0 l_layerInterface) (jm_getHalfDepth_0 l_layerInterface))) (JR.i32 (+ (jm_getZP_0 l_layerInterface2) (jm_getHalfDepth_0 l_layerInterface2))))))
        (cl-return-from jreturn (jm_sqrt_1 (JR.lexicalField this 'f_mathUtil) (JR.i32 (+ (JR.i32 (+ (JR.i32 (* l_dx l_dx)) (JR.i32 (* l_dy l_dy)))) (JR.i32 (* l_dz l_dz)))))))))

    
(unless (fboundp 'jm_getDistanceAt_2) (cl-defgeneric jm_getDistanceAt_2 (this p1 p2)))
(cl-defmethod jm_getDistanceAt_2 ((this LayerDistanceUtil) l_layerInterface l_point)
  (let (l_dx l_dy)
    (cl-block jreturn
        (setf l_dx (JR.i32 (- (jm_getXP_0 l_layerInterface) (jm_getX_0 l_point))))
        (setf l_dy (JR.i32 (- (jm_getYP_0 l_layerInterface) (jm_getY_0 l_point))))
        (cl-return-from jreturn (jm_sqrt_1 (JR.lexicalField this 'f_mathUtil) (JR.i32 (+ (JR.i32 (* l_dx l_dx)) (JR.i32 (* l_dy l_dy)))))))))


(JR.classPackage "LayerDistanceUtil" "org.allbinary.math")

