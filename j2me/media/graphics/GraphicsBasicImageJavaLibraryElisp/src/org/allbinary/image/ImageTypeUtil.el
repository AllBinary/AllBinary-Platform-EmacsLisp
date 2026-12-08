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
;;;; package org.allbinary.image

(defclass ImageTypeUtil (JObject)
  ((f_PNG :initform nil)
   (f_JPG :initform nil)
   (f_GIF :initform nil)
   (f_list :initform nil)))

(defvar ImageTypeUtil.jcell_SINGLETON :jnone)
(defun ImageTypeUtil.jstatic_SINGLETON ()
  (when (eq ImageTypeUtil.jcell_SINGLETON :jnone) (setq ImageTypeUtil.jcell_SINGLETON nil) (setq ImageTypeUtil.jcell_SINGLETON (ImageTypeUtil.jnew_0)))
  ImageTypeUtil.jcell_SINGLETON)
(defun ImageTypeUtil.jset_SINGLETON (value) (setq ImageTypeUtil.jcell_SINGLETON value))
(gv-define-simple-setter ImageTypeUtil.jstatic_SINGLETON ImageTypeUtil.jset_SINGLETON)

    
(defun ImageTypeUtil.jnew_0 ()
  (let ((this (make-instance 'ImageTypeUtil)))
    (ImageTypeUtil.jinit_0 this)
    this))

(defun ImageTypeUtil.jinit_0 (this)
    (setf (slot-value this 'f_PNG) "png")
    (setf (slot-value this 'f_JPG) "jpg")
    (setf (slot-value this 'f_GIF) "gif")
    (setf (slot-value this 'f_list) (BasicArrayListD.jnew_0))
  (let ()
    (cl-block jreturn
        (jm_add_1 (JR.lexicalField this 'f_list) (JR.lexicalField this 'f_JPG))
        (jm_add_1 (JR.lexicalField this 'f_list) (JR.lexicalField this 'f_GIF))
        (jm_add_1 (JR.lexicalField this 'f_list) (JR.lexicalField this 'f_PNG))))
  this)

    
(unless (fboundp 'jm_isSupported_1) (cl-defgeneric jm_isSupported_1 (this p1)))
(cl-defmethod jm_isSupported_1 ((this ImageTypeUtil) l_mediaFileType)
  (let (l_name l_index)
    (cl-block jreturn
        (setf l_mediaFileType (JR.toLowerCase l_mediaFileType))
        (progn
            (setf l_index (JR.i32 (- (jm_size_0 (JR.lexicalField this 'f_list)) 1)))
            (cl-block jbreak (while (>= l_index 0)
                (cl-block jcontinue
            (setf l_name (aref (slot-value (JR.lexicalField this 'f_list) 'f_objectArray) l_index))
            (if (= (JR.compareTo l_mediaFileType l_name) 0)
                (progn
                (cl-return-from jreturn t))))
                (setf l_index (JR.i32 (- l_index 1))))))
        (cl-return-from jreturn nil))))

    
(defun ImageTypeUtil.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (ImageTypeUtil.jstatic_SINGLETON)))))


(JR.classPackage "ImageTypeUtil" "org.allbinary.image")

