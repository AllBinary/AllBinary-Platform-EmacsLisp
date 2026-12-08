;;; -*- lexical-binding: t; -*-
;;;; 
;;;; AllBinary Open License Version 1 
;;;; Copyright (c) 2022 AllBinary 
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
;;;; package min3d.core

(defclass Renderer (JObject)
  ())

(defun Renderer.jnew_0 ()
  (let ((this (make-instance 'Renderer)))
    (Renderer.jinit_0 this)
    this))

(defun Renderer.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_onSurfaceCreated_2) (cl-defgeneric jm_onSurfaceCreated_2 (this p1 p2)))
(cl-defmethod jm_onSurfaceCreated_2 ((this Renderer) l_gl l_config)
  (JR.throw (JR.newException "AbstractMethodError" "onSurfaceCreated")))

    
(unless (fboundp 'jm_onSurfaceChanged_3) (cl-defgeneric jm_onSurfaceChanged_3 (this p1 p2 p3)))
(cl-defmethod jm_onSurfaceChanged_3 ((this Renderer) l_gl l_width l_height)
  (JR.throw (JR.newException "AbstractMethodError" "onSurfaceChanged")))

    
(unless (fboundp 'jm_onDrawFrame_1) (cl-defgeneric jm_onDrawFrame_1 (this p1)))
(cl-defmethod jm_onDrawFrame_1 ((this Renderer) l_gl)
  (JR.throw (JR.newException "AbstractMethodError" "onDrawFrame")))


(JR.classPackage "Renderer" "min3d.core")

