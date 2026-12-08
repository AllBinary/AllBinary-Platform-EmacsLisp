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
;;;; package org.allbinary.graphics

(defclass RendererStateFactory (JObject)
  ((f_loaded :initform nil)
   (f_surfaceChanged :initform nil)))

(defvar RendererStateFactory.jcell_instance :jnone)
(defun RendererStateFactory.jstatic_instance ()
  (when (eq RendererStateFactory.jcell_instance :jnone) (setq RendererStateFactory.jcell_instance nil) (setq RendererStateFactory.jcell_instance (RendererStateFactory.jnew_0)))
  RendererStateFactory.jcell_instance)
(defun RendererStateFactory.jset_instance (value) (setq RendererStateFactory.jcell_instance value))
(gv-define-simple-setter RendererStateFactory.jstatic_instance RendererStateFactory.jset_instance)

(defun RendererStateFactory.jnew_0 ()
  (let ((this (make-instance 'RendererStateFactory)))
    (RendererStateFactory.jinit_0 this)
    this))

(defun RendererStateFactory.jinit_0 (this)
    (setf (slot-value this 'f_loaded) nil)
    (setf (slot-value this 'f_surfaceChanged) nil)
  this)

    
(defun RendererStateFactory.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (RendererStateFactory.jstatic_instance)))))

    
(unless (fboundp 'jm_setLoaded_1) (cl-defgeneric jm_setLoaded_1 (this p1)))
(cl-defmethod jm_setLoaded_1 ((this RendererStateFactory) l_loaded)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_loaded) l_loaded))))

    
(unless (fboundp 'jm_isLoaded_0) (cl-defgeneric jm_isLoaded_0 (this)))
(cl-defmethod jm_isLoaded_0 ((this RendererStateFactory))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_loaded)))))

    
(unless (fboundp 'jm_setSurfaceChanged_1) (cl-defgeneric jm_setSurfaceChanged_1 (this p1)))
(cl-defmethod jm_setSurfaceChanged_1 ((this RendererStateFactory) l_initialized)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_surfaceChanged) l_initialized))))

    
(unless (fboundp 'jm_isSurfaceChanged_0) (cl-defgeneric jm_isSurfaceChanged_0 (this)))
(cl-defmethod jm_isSurfaceChanged_0 ((this RendererStateFactory))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_surfaceChanged)))))


(JR.classPackage "RendererStateFactory" "org.allbinary.graphics")

