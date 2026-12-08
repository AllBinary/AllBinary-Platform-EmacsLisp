;;; -*- lexical-binding: t; -*-
;;;; 
;;;; AllBinary Open License Version 1 
;;;; Copyright (c) 2025 AllBinary 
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
;;;; package org.allbinary.graphics.opengles

(defclass OrthogonalLightingOpenGLProcessorFactory (JObject)
  ((f_sceneLightingOrthogonalModeOpenGLProcessor :initform nil)
   (f_sceneLightsOrthogonalModeOpenGLProcessor :initform nil)))

(defvar OrthogonalLightingOpenGLProcessorFactory.jcell_instance :jnone)
(defun OrthogonalLightingOpenGLProcessorFactory.jstatic_instance ()
  (when (eq OrthogonalLightingOpenGLProcessorFactory.jcell_instance :jnone) (setq OrthogonalLightingOpenGLProcessorFactory.jcell_instance nil) (setq OrthogonalLightingOpenGLProcessorFactory.jcell_instance (OrthogonalLightingOpenGLProcessorFactory.jnew_0)))
  OrthogonalLightingOpenGLProcessorFactory.jcell_instance)
(defun OrthogonalLightingOpenGLProcessorFactory.jset_instance (value) (setq OrthogonalLightingOpenGLProcessorFactory.jcell_instance value))
(gv-define-simple-setter OrthogonalLightingOpenGLProcessorFactory.jstatic_instance OrthogonalLightingOpenGLProcessorFactory.jset_instance)

(defun OrthogonalLightingOpenGLProcessorFactory.jnew_0 ()
  (let ((this (make-instance 'OrthogonalLightingOpenGLProcessorFactory)))
    (OrthogonalLightingOpenGLProcessorFactory.jinit_0 this)
    this))

(defun OrthogonalLightingOpenGLProcessorFactory.jinit_0 (this)
    (setf (slot-value this 'f_sceneLightingOrthogonalModeOpenGLProcessor) (NullOpenGLProcessorFactory.jm_getInstance_0))
    (setf (slot-value this 'f_sceneLightsOrthogonalModeOpenGLProcessor) (NullOpenGLProcessorFactory.jm_getInstance_0))
  this)

    
(defun OrthogonalLightingOpenGLProcessorFactory.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (OrthogonalLightingOpenGLProcessorFactory.jstatic_instance)))))


(JR.classPackage "OrthogonalLightingOpenGLProcessorFactory" "org.allbinary.graphics.opengles")

