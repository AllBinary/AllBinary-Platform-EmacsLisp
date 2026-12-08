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

(defclass RelativeRelationship (JObject)
  ((f_typesAllowedList :initform nil)
   (f_x :initform 0)
   (f_y :initform 0)
   (f_z :initform 0)))

(defvar RelativeRelationship.jcell_NULL_RELATIVE_RELATIONSHIP :jnone)
(defun RelativeRelationship.jstatic_NULL_RELATIVE_RELATIONSHIP ()
  (when (eq RelativeRelationship.jcell_NULL_RELATIVE_RELATIONSHIP :jnone) (setq RelativeRelationship.jcell_NULL_RELATIVE_RELATIONSHIP nil) (setq RelativeRelationship.jcell_NULL_RELATIVE_RELATIONSHIP (RelativeRelationship.jnew_2 (slot-value (PointFactory.jm_getInstance_0) 'f_ZERO_ZERO) (jm_getImmutableInstance_0 (BasicArrayListUtil.jm_getInstance_0)))))
  RelativeRelationship.jcell_NULL_RELATIVE_RELATIONSHIP)
(defun RelativeRelationship.jset_NULL_RELATIVE_RELATIONSHIP (value) (setq RelativeRelationship.jcell_NULL_RELATIVE_RELATIONSHIP value))
(gv-define-simple-setter RelativeRelationship.jstatic_NULL_RELATIVE_RELATIONSHIP RelativeRelationship.jset_NULL_RELATIVE_RELATIONSHIP)

    
(defun RelativeRelationship.jnew_2 (l_point l_typesAllowedList)
  (let ((this (make-instance 'RelativeRelationship)))
    (RelativeRelationship.jinit_2 this l_point l_typesAllowedList)
    this))

(defun RelativeRelationship.jinit_2 (this l_point l_typesAllowedList)
    
    
    
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_x) (jm_getX_0 l_point))
        (setf (JR.lexicalField this 'f_y) (jm_getY_0 l_point))
        (setf (JR.lexicalField this 'f_z) (jm_getZ_0 l_point))
        (setf (JR.lexicalField this 'f_typesAllowedList) l_typesAllowedList)))
  this)

    
(unless (fboundp 'jm_getX_0) (cl-defgeneric jm_getX_0 (this)))
(cl-defmethod jm_getX_0 ((this RelativeRelationship))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_x)))))

    
(unless (fboundp 'jm_getY_0) (cl-defgeneric jm_getY_0 (this)))
(cl-defmethod jm_getY_0 ((this RelativeRelationship))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_y)))))

    
(unless (fboundp 'jm_getZ_0) (cl-defgeneric jm_getZ_0 (this)))
(cl-defmethod jm_getZ_0 ((this RelativeRelationship))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_z)))))

    
(unless (fboundp 'jm_getTypesAllowedList_0) (cl-defgeneric jm_getTypesAllowedList_0 (this)))
(cl-defmethod jm_getTypesAllowedList_0 ((this RelativeRelationship))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_typesAllowedList)))))

    
(unless (fboundp 'jm_setTypesAllowedList_1) (cl-defgeneric jm_setTypesAllowedList_1 (this p1)))
(cl-defmethod jm_setTypesAllowedList_1 ((this RelativeRelationship) l_typesAllowedList)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_typesAllowedList) l_typesAllowedList))))


(JR.classPackage "RelativeRelationship" "org.allbinary.graphics")

