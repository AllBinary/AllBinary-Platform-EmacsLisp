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
;;;; package org.allbinary.image.opengles

(defclass OpenGLESImageDraw (JObject)
  ())

(defvar OpenGLESImageDraw.jcell_instance :jnone)
(defun OpenGLESImageDraw.jstatic_instance ()
  (when (eq OpenGLESImageDraw.jcell_instance :jnone) (setq OpenGLESImageDraw.jcell_instance nil) (setq OpenGLESImageDraw.jcell_instance (OpenGLESImageDraw.jnew_0)))
  OpenGLESImageDraw.jcell_instance)
(defun OpenGLESImageDraw.jset_instance (value) (setq OpenGLESImageDraw.jcell_instance value))
(gv-define-simple-setter OpenGLESImageDraw.jstatic_instance OpenGLESImageDraw.jset_instance)

(defun OpenGLESImageDraw.jnew_0 ()
  (let ((this (make-instance 'OpenGLESImageDraw)))
    (OpenGLESImageDraw.jinit_0 this)
    this))

(defun OpenGLESImageDraw.jinit_0 (this)
  this)

    
(defun OpenGLESImageDraw.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (OpenGLESImageDraw.jstatic_instance)))))

    
(unless (fboundp 'jm_drawRegion_9) (cl-defgeneric jm_drawRegion_9 (this p1 p2 p3 p4 p5 p6 p7 p8 p9)))
(cl-defmethod jm_drawRegion_9 ((this OpenGLESImageDraw) l_gl l_viewHeight l_x_src l_y_src l_width l_height l_x l_y l_z)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_draw_4) (cl-defgeneric jm_draw_4 (this p1 p2 p3 p4)))
(cl-defmethod jm_draw_4 ((this OpenGLESImageDraw) l_gl l_x l_y l_z)
  (let ()
    (cl-block jreturn nil)))


(JR.classPackage "OpenGLESImageDraw" "org.allbinary.image.opengles")

