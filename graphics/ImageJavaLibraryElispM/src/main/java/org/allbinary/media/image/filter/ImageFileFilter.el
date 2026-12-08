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
;;;; package org.allbinary.media.image.filter

;TWB - replace with file visitor version
(defclass ImageFileFilter (FileFilter)
  ())

(defun ImageFileFilter.jnew_0 ()
  (let ((this (make-instance 'ImageFileFilter)))
    (ImageFileFilter.jinit_0 this)
    this))

(defun ImageFileFilter.jinit_0 (this)
  (JR.superInit "FileFilter" 0 this)
  this)

    
(unless (fboundp 'jm_accept_1) (cl-defgeneric jm_accept_1 (this p1)))
(cl-defmethod jm_accept_1 ((this ImageFileFilter) l_f)
  (let (l_s l_i l_ext)
    (cl-block jreturn
        (if (jm_isDirectory_0 l_f)
            (progn
            (cl-return-from jreturn t)))
        (setf l_s (jm_getName_0 l_f))
        (setf l_i (JR.lastIndexOf l_s ?\.))
        (if (and (> l_i 0) (< l_i (JR.i32 (- (length l_s) 1))))
            (progn
            (setf l_ext (JR.toLowerCase (JR.substring l_s (JR.i32 (+ l_i 1)))))
            (if (or (equal l_ext "jpg") (equal l_ext "jpeg"))
                (progn
                (cl-return-from jreturn t)))))
        (cl-return-from jreturn nil))))

    
(unless (fboundp 'jm_getDescription_0) (cl-defgeneric jm_getDescription_0 (this)))
(cl-defmethod jm_getDescription_0 ((this ImageFileFilter))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn "Accepts .jpg and .jpeg files"))))
(JR.inheritStatics "ImageFileFilter" "FileFilter")


(JR.classPackage "ImageFileFilter" "org.allbinary.media.image.filter")

