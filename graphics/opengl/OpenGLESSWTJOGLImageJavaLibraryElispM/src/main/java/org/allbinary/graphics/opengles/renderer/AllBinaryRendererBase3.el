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
;;;; package org.allbinary.graphics.opengles.renderer

(defclass AllBinaryRendererBase3 (JObject)
  ((f_list :initform nil)))

(defun AllBinaryRendererBase3.jnew_0 ()
  (let ((this (make-instance 'AllBinaryRendererBase3)))
    (AllBinaryRendererBase3.jinit_0 this)
    this))

(defun AllBinaryRendererBase3.jinit_0 (this)
    (setf (slot-value this 'f_list) (BasicArrayListD.jnew_0))
  this)

    
(unless (fboundp 'jm_update_1) (cl-defgeneric jm_update_1 (this p1)))
(cl-defmethod jm_update_1 ((this AllBinaryRendererBase3) l_gl)
  (let (l_openGLESImage)
    (cl-block jreturn
        (cl-block jbreak (while (> (jm_size_0 (JR.lexicalField this 'f_list)) 0)
                (cl-block jcontinue
            (setf l_openGLESImage (jm_removeAt_1 (JR.lexicalField this 'f_list) 0))
            (if (not (null l_openGLESImage))
                (progn
                (jm_set_1 l_openGLESImage l_gl)))))))))

    
(unless (fboundp 'jm_add_1) (cl-defgeneric jm_add_1 (this p1)))
(cl-defmethod jm_add_1 ((this AllBinaryRendererBase3) l_image)
  (let ()
    (cl-block jreturn
        (jm_add_1 (JR.lexicalField this 'f_list) l_image))))


(JR.classPackage "AllBinaryRendererBase3" "org.allbinary.graphics.opengles.renderer")

