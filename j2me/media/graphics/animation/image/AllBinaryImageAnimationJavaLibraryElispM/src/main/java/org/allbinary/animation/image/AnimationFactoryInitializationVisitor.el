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
;;;; package org.allbinary.animation.image

(defclass AnimationFactoryInitializationVisitor (JObject)
  ((f_width :initform 0)
   (f_height :initform 0)
   (f_dx :initform 0)
   (f_dy :initform 0)
   (f_originalDx :initform 0)
   (f_originalDy :initform 0)))

(defun AnimationFactoryInitializationVisitor.jnew_0 ()
  (let ((this (make-instance 'AnimationFactoryInitializationVisitor)))
    (AnimationFactoryInitializationVisitor.jinit_0 this)
    this))

(defun AnimationFactoryInitializationVisitor.jinit_0 (this)
    
    
    
    
    
    
  this)

    
(unless (fboundp 'jm_visit_0) (cl-defgeneric jm_visit_0 (this)))
(cl-defmethod jm_visit_0 ((this AnimationFactoryInitializationVisitor))
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_toString_0) (cl-defgeneric jm_toString_0 (this)))
(cl-defmethod jm_toString_0 ((this AnimationFactoryInitializationVisitor))
  (let (l_commonSeps l_commonLabels l_stringBuffer)
    (cl-block jreturn
        (setf l_commonSeps (CommonSeps.jm_getInstance_0))
        (setf l_commonLabels (CommonLabels.jm_getInstance_0))
        (setf l_stringBuffer (StringMaker.jnew_0))
        (jm_appendfloat_1 (jm_append_1 l_stringBuffer (slot-value (PositionStrings.jm_getInstance_0) 'f_DX_LABEL)) (float (JR.lexicalField this 'f_dx)))
        (jm_appendfloat_1 (jm_append_1 l_stringBuffer (slot-value (PositionStrings.jm_getInstance_0) 'f_DY_LABEL)) (float (JR.lexicalField this 'f_dy)))
        (jm_append_1 l_stringBuffer (slot-value l_commonLabels 'f_WIDTH_LABEL))
        (jm_appendint_1 l_stringBuffer (JR.lexicalField this 'f_width))
        (jm_append_1 l_stringBuffer (slot-value l_commonSeps 'f_SPACE))
        (jm_append_1 l_stringBuffer (slot-value l_commonLabels 'f_HEIGHT_LABEL))
        (jm_appendint_1 l_stringBuffer (JR.lexicalField this 'f_height))
        (cl-return-from jreturn (jm_toString_0 l_stringBuffer)))))


(JR.classPackage "AnimationFactoryInitializationVisitor" "org.allbinary.animation.image")

