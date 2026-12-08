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

(defclass OpenGLESImageExclusionUtil (JObject)
  ((f_EXCLUSION :initform nil)
   (f_list :initform nil)))

(defvar OpenGLESImageExclusionUtil.jcell_instance :jnone)
(defun OpenGLESImageExclusionUtil.jstatic_instance ()
  (when (eq OpenGLESImageExclusionUtil.jcell_instance :jnone) (setq OpenGLESImageExclusionUtil.jcell_instance nil) (setq OpenGLESImageExclusionUtil.jcell_instance (OpenGLESImageExclusionUtil.jnew_0)))
  OpenGLESImageExclusionUtil.jcell_instance)
(defun OpenGLESImageExclusionUtil.jset_instance (value) (setq OpenGLESImageExclusionUtil.jcell_instance value))
(gv-define-simple-setter OpenGLESImageExclusionUtil.jstatic_instance OpenGLESImageExclusionUtil.jset_instance)

    
(defun OpenGLESImageExclusionUtil.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (OpenGLESImageExclusionUtil.jstatic_instance)))))

    
(defun OpenGLESImageExclusionUtil.jnew_0 ()
  (let ((this (make-instance 'OpenGLESImageExclusionUtil)))
    (OpenGLESImageExclusionUtil.jinit_0 this)
    this))

(defun OpenGLESImageExclusionUtil.jinit_0 (this)
    (setf (slot-value this 'f_EXCLUSION) "font")
    (setf (slot-value this 'f_list) (BasicArrayListD.jnew_0))
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_isCustomScaling_1) (cl-defgeneric jm_isCustomScaling_1 (this p1)))
(cl-defmethod jm_isCustomScaling_1 ((this OpenGLESImageExclusionUtil) l_image)
  (let (l_imageName l_isNormalScaling l_size l_name l_index)
    (cl-block jreturn
        (setf l_imageName (jm_getName_0 l_image))
        (setf l_isNormalScaling (or (= (jm_size_0 (JR.lexicalField this 'f_list)) 0) (JR.startsWith l_imageName (JR.lexicalField this 'f_EXCLUSION))))
        (if l_isNormalScaling
            (progn
            (cl-return-from jreturn nil))
            (progn
            (setf l_size (jm_size_0 (JR.lexicalField this 'f_list)))
            (setf l_name nil)
            (progn
                (setf l_index 0)
                (cl-block jbreak (while (< l_index l_size)
                    (cl-block jcontinue
                (setf l_name (jm_get_1 (JR.lexicalField this 'f_list) l_index))
                (if (JR.startsWith l_imageName l_name)
                    (progn
                    (setf l_isNormalScaling t))))
                    (setf l_index (JR.i32 (+ l_index 1))))))))
        (if l_isNormalScaling
            (progn
            (cl-return-from jreturn nil))
            (progn
            (cl-return-from jreturn t))))))


(JR.classPackage "OpenGLESImageExclusionUtil" "org.allbinary.image.opengles")

