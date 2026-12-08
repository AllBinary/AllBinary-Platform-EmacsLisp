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
;;;; package org.allbinary.graphics.opengles.shader

(defclass CompositeShaderUpdater (ShaderUpdater)
  ((f_commonSeps :initform nil)
   (f_shaderStrings :initform nil)
   (f_uniformBlockHandleArray :initform nil)
   (f_uniformBlockArray :initform nil)
   (f_uniformHandleArray :initform nil)
   (f_uniformArray :initform nil)
   (f_attributeHandleArray :initform nil)
   (f_attributeArray :initform nil)))

(defvar CompositeShaderUpdater.jcell_instanceC :jnone)
(defun CompositeShaderUpdater.jstatic_instanceC ()
  (when (eq CompositeShaderUpdater.jcell_instanceC :jnone) (setq CompositeShaderUpdater.jcell_instanceC nil) (setq CompositeShaderUpdater.jcell_instanceC (CompositeShaderUpdater.jnew_4 (jm_getArrayInstance_0 (StringUtil.jm_getInstance_0)) (jm_getArrayInstance_0 (StringUtil.jm_getInstance_0)) (jm_getArrayInstance_0 (StringUtil.jm_getInstance_0)) (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_INT_ARRAY))))
  CompositeShaderUpdater.jcell_instanceC)
(defun CompositeShaderUpdater.jset_instanceC (value) (setq CompositeShaderUpdater.jcell_instanceC value))
(gv-define-simple-setter CompositeShaderUpdater.jstatic_instanceC CompositeShaderUpdater.jset_instanceC)

    
(defun CompositeShaderUpdater.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (CompositeShaderUpdater.jstatic_instanceC)))))

    
(defun CompositeShaderUpdater.jnew_4 (l_uniformBlockArray l_uniformArray l_attributeArray l_attributeHandleArray)
  (let ((this (make-instance 'CompositeShaderUpdater)))
    (CompositeShaderUpdater.jinit_4 this l_uniformBlockArray l_uniformArray l_attributeArray l_attributeHandleArray)
    this))

(defun CompositeShaderUpdater.jinit_4 (this l_uniformBlockArray l_uniformArray l_attributeArray l_attributeHandleArray)
  (JR.superInit "ShaderUpdater" 0 this)
    (setf (slot-value this 'f_commonSeps) (CommonSeps.jm_getInstance_0))
    (setf (slot-value this 'f_shaderStrings) (ShaderStrings.jm_getInstance_0))
    
    
    
    
    
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_uniformBlockArray) l_uniformBlockArray)
        (setf (JR.lexicalField this 'f_uniformBlockHandleArray) (JR.tagArray "I" (JR.newArray 0 (length (JR.lexicalField this 'f_uniformBlockArray)))))
        (setf (JR.lexicalField this 'f_uniformArray) l_uniformArray)
        (setf (JR.lexicalField this 'f_uniformHandleArray) (JR.tagArray "I" (JR.newArray 0 (length (JR.lexicalField this 'f_uniformArray)))))
        (setf (JR.lexicalField this 'f_attributeArray) l_attributeArray)
        (setf (JR.lexicalField this 'f_attributeHandleArray) l_attributeHandleArray)))
  this)

    
(unless (fboundp 'jm_onSurfaceCreated_3) (cl-defgeneric jm_onSurfaceCreated_3 (this p1 p2 p3)))
(cl-defmethod jm_onSurfaceCreated_3 ((this CompositeShaderUpdater) l_gl l_eglConfig l_programHandle)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_onSurfaceDestroyed_1) (cl-defgeneric jm_onSurfaceDestroyed_1 (this p1)))
(cl-defmethod jm_onSurfaceDestroyed_1 ((this CompositeShaderUpdater) l_gl)
  (let ()
    (cl-block jreturn nil)))
(JR.inheritStatics "CompositeShaderUpdater" "ShaderUpdater")


(JR.classPackage "CompositeShaderUpdater" "org.allbinary.graphics.opengles.shader")

