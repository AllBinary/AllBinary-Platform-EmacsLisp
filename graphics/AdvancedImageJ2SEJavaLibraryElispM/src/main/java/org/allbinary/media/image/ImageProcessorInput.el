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
;;;; package org.allbinary.media.image

(defclass ImageProcessorInput (JObject)
  ((f_bufferedImageArray :initform nil)
   (f_files :initform nil)))

    
(defun ImageProcessorInput.jnew_2 (l_files l_bufferedImageArray)
  (let ((this (make-instance 'ImageProcessorInput)))
    (ImageProcessorInput.jinit_2 this l_files l_bufferedImageArray)
    this))

(defun ImageProcessorInput.jinit_2 (this l_files l_bufferedImageArray)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "" 0 this)
    
     nil)
        (setf (JR.lexicalField this 'f_bufferedImageArray) l_bufferedImageArray)
        (setf (JR.lexicalField this 'f_files) l_files)))
  this)

    
(unless (fboundp 'jm_getBufferedImageArray_0) (cl-defgeneric jm_getBufferedImageArray_0 (this)))
(cl-defmethod jm_getBufferedImageArray_0 ((this ImageProcessorInput))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_bufferedImageArray)))))

    
(unless (fboundp 'jm_getFiles_0) (cl-defgeneric jm_getFiles_0 (this)))
(cl-defmethod jm_getFiles_0 ((this ImageProcessorInput))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_files)))))


(JR.classPackage "ImageProcessorInput" "org.allbinary.media.image")

