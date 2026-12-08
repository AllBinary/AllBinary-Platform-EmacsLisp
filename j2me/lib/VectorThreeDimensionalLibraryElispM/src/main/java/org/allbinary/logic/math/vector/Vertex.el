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
;;;; package org.allbinary.logic.math.vector

(defclass Vertex (JObject)
  ((f_x :initform nil)
   (f_y :initform nil)
   (f_z :initform nil)))

    
(defun Vertex.jnew_0 ()
  (let ((this (make-instance 'Vertex)))
    (Vertex.jinit_0 this)
    this))

(defun Vertex.jinit_0 (this)
    (setf (slot-value this 'f_x) (BasicDecimal.jnew_1 0))
    (setf (slot-value this 'f_y) (BasicDecimal.jnew_1 0))
    (setf (slot-value this 'f_z) (BasicDecimal.jnew_1 0))
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_toString_0) (cl-defgeneric jm_toString_0 (this)))
(cl-defmethod jm_toString_0 ((this Vertex))
  (let (l_stringBuffer l_positionStrings)
    (cl-block jreturn
        (setf l_stringBuffer (StringMaker.jnew_0))
        (setf l_positionStrings (PositionStrings.jm_getInstance_0))
        (jm_append_1 l_stringBuffer (slot-value l_positionStrings 'f_X_LABEL))
        (jm_append_1 l_stringBuffer (jm_toString_0 (JR.lexicalField this 'f_x)))
        (jm_append_1 l_stringBuffer (slot-value (CommonSeps.jm_getInstance_0) 'f_SPACE))
        (jm_append_1 l_stringBuffer (slot-value l_positionStrings 'f_Y_LABEL))
        (jm_append_1 l_stringBuffer (jm_toString_0 (JR.lexicalField this 'f_y)))
        (jm_append_1 l_stringBuffer (slot-value (CommonSeps.jm_getInstance_0) 'f_SPACE))
        (jm_append_1 l_stringBuffer (slot-value l_positionStrings 'f_Z_LABEL))
        (jm_append_1 l_stringBuffer (jm_toString_0 (JR.lexicalField this 'f_z)))
        (cl-return-from jreturn (jm_toString_0 l_stringBuffer)))))


(JR.classPackage "Vertex" "org.allbinary.logic.math.vector")

