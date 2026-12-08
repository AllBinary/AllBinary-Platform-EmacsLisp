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
;;;; package org.allbinary.graphics

(defclass GPoint (JObject)
  ((f_x :initform 0)
   (f_y :initform 0)
   (f_z :initform 0)))

(defvar GPoint.jcell_POINT_LABEL :jnone)
(defun GPoint.jstatic_POINT_LABEL ()
  (when (eq GPoint.jcell_POINT_LABEL :jnone) (setq GPoint.jcell_POINT_LABEL nil) (setq GPoint.jcell_POINT_LABEL "Point: "))
  GPoint.jcell_POINT_LABEL)
(defun GPoint.jset_POINT_LABEL (value) (setq GPoint.jcell_POINT_LABEL value))
(gv-define-simple-setter GPoint.jstatic_POINT_LABEL GPoint.jset_POINT_LABEL)

    
(defun GPoint.jm_getInstance_1 (l_point)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (GPoint.jnew_3 (jm_getX_0 l_point) (jm_getY_0 l_point) (jm_getZ_0 l_point))))))

    
(defun GPoint.jnew_3 (l_x l_y l_z)
  (let ((this (make-instance 'GPoint)))
    (GPoint.jinit_3 this l_x l_y l_z)
    this))

(defun GPoint.jinit_3 (this l_x l_y l_z)
    
    
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_x) l_x)
        (setf (JR.lexicalField this 'f_y) l_y)
        (setf (JR.lexicalField this 'f_z) l_z)))
  this)

    
(unless (fboundp 'jm_getX_0) (cl-defgeneric jm_getX_0 (this)))
(cl-defmethod jm_getX_0 ((this GPoint))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_x)))))

    
(unless (fboundp 'jm_getY_0) (cl-defgeneric jm_getY_0 (this)))
(cl-defmethod jm_getY_0 ((this GPoint))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_y)))))

    
(unless (fboundp 'jm_getZ_0) (cl-defgeneric jm_getZ_0 (this)))
(cl-defmethod jm_getZ_0 ((this GPoint))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_z)))))

    
(unless (fboundp 'jm_getRawX_0) (cl-defgeneric jm_getRawX_0 (this)))
(cl-defmethod jm_getRawX_0 ((this GPoint))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_x)))))

    
(unless (fboundp 'jm_getRawY_0) (cl-defgeneric jm_getRawY_0 (this)))
(cl-defmethod jm_getRawY_0 ((this GPoint))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_y)))))

    
(unless (fboundp 'jm_getRawZ_0) (cl-defgeneric jm_getRawZ_0 (this)))
(cl-defmethod jm_getRawZ_0 ((this GPoint))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_z)))))

    
(unless (fboundp 'jm_toString_0) (cl-defgeneric jm_toString_0 (this)))
(cl-defmethod jm_toString_0 ((this GPoint))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (GPoint.jm_toStringStatic_3 (jm_getX_0 this) (jm_getY_0 this) (jm_getZ_0 this))))))

    
(defun GPoint.jm_toStringStatic_3 (l_x l_y l_z)
  (let (l_stringBuffer l_positionStrings)
    (cl-block jreturn
        (setf l_stringBuffer (StringMaker.jnew_0))
        (setf l_positionStrings (PositionStrings.jm_getInstance_0))
        (jm_append_1 l_stringBuffer (GPoint.jstatic_POINT_LABEL))
        (jm_append_1 l_stringBuffer (slot-value l_positionStrings 'f_X_LABEL))
        (jm_appendint_1 l_stringBuffer l_x)
        (jm_append_1 l_stringBuffer (slot-value (CommonSeps.jm_getInstance_0) 'f_SPACE))
        (jm_append_1 l_stringBuffer (slot-value l_positionStrings 'f_Y_LABEL))
        (jm_appendint_1 l_stringBuffer l_y)
        (jm_append_1 l_stringBuffer (slot-value (CommonSeps.jm_getInstance_0) 'f_SPACE))
        (jm_append_1 l_stringBuffer (slot-value l_positionStrings 'f_Z_LABEL))
        (jm_appendint_1 l_stringBuffer l_z)
        (cl-return-from jreturn (jm_toString_0 l_stringBuffer)))))


(JR.classPackage "GPoint" "org.allbinary.graphics")

