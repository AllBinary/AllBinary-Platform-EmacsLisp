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
;;;; package org.allbinary.direction

(defclass Direction (JObject)
  ((f_name :initform nil)
   (f_otherName :initform nil)
   (f_value :initform 0)
   (f_frameFactor :initform 0)))

(defvar Direction.jcell_directionArray :jnone)
(defun Direction.jstatic_directionArray ()
  (when (eq Direction.jcell_directionArray :jnone) (setq Direction.jcell_directionArray nil) (setq Direction.jcell_directionArray (JR.newArray nil 13)))
  Direction.jcell_directionArray)
(defun Direction.jset_directionArray (value) (setq Direction.jcell_directionArray value))
(gv-define-simple-setter Direction.jstatic_directionArray Direction.jset_directionArray)

    
(defun Direction.jnew_4 (l_name l_otherName l_value l_frameFactor)
  (let ((this (make-instance 'Direction)))
    (Direction.jinit_4 this l_name l_otherName l_value l_frameFactor)
    this))

(defun Direction.jinit_4 (this l_name l_otherName l_value l_frameFactor)
    
    
    
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_name) l_name)
        (setf (JR.lexicalField this 'f_otherName) l_otherName)
        (setf (JR.lexicalField this 'f_value) l_value)
        (setf (JR.lexicalField this 'f_frameFactor) l_frameFactor)
        (setf (aref (Direction.jstatic_directionArray) l_value) this)))
  this)

    
(defun Direction.jm_getInstance_1 (l_direction)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (aref (Direction.jstatic_directionArray) l_direction)))))

    
(unless (fboundp 'jm_getValue_0) (cl-defgeneric jm_getValue_0 (this)))
(cl-defmethod jm_getValue_0 ((this Direction))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_value)))))

    
(unless (fboundp 'jm_getFrameFactor_0) (cl-defgeneric jm_getFrameFactor_0 (this)))
(cl-defmethod jm_getFrameFactor_0 ((this Direction))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_frameFactor)))))

    
(unless (fboundp 'jm_getOtherName_0) (cl-defgeneric jm_getOtherName_0 (this)))
(cl-defmethod jm_getOtherName_0 ((this Direction))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_otherName)))))

    
(unless (fboundp 'jm_getName_0) (cl-defgeneric jm_getName_0 (this)))
(cl-defmethod jm_getName_0 ((this Direction))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_name)))))

    
(unless (fboundp 'jm_toString_0) (cl-defgeneric jm_toString_0 (this)))
(cl-defmethod jm_toString_0 ((this Direction))
  (let (l_stringBuffer)
    (cl-block jreturn
        (setf l_stringBuffer (StringMaker.jnew_0))
        (jm_append_1 l_stringBuffer "Direction: ")
        (jm_append_1 l_stringBuffer (jm_getName_0 this))
        (jm_append_1 l_stringBuffer " Or: ")
        (jm_append_1 l_stringBuffer (jm_getOtherName_0 this))
        (jm_append_1 l_stringBuffer " Value: ")
        (jm_appendint_1 l_stringBuffer (JR.lexicalField this 'f_value))
        (cl-return-from jreturn (jm_toString_0 l_stringBuffer)))))


(JR.classPackage "Direction" "org.allbinary.direction")

