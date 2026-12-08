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
;;;; package org.allbinary.image.gui

(defclass ImageIconUnique (ImageIcon)
  ((f_id :initform 0)))

    
(defun ImageIconUnique.jnew_2 (l_bufferedImage l_index)
  (let ((this (make-instance 'ImageIconUnique)))
    (ImageIconUnique.jinit_2 this l_bufferedImage l_index)
    this))

(defun ImageIconUnique.jinit_2 (this l_bufferedImage l_index)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "ImageIcon" 1 this l_bufferedImage)
     nil)
        (jm_setId_1 this l_index)))
  this)

    
(unless (fboundp 'jm_getId_0) (cl-defgeneric jm_getId_0 (this)))
(cl-defmethod jm_getId_0 ((this ImageIconUnique))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_id)))))

    
(unless (fboundp 'jm_setId_1) (cl-defgeneric jm_setId_1 (this p1)))
(cl-defmethod jm_setId_1 ((this ImageIconUnique) l_id)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_id) l_id))))
(JR.inheritStatics "ImageIconUnique" "ImageIcon")


(JR.classPackage "ImageIconUnique" "org.allbinary.image.gui")

