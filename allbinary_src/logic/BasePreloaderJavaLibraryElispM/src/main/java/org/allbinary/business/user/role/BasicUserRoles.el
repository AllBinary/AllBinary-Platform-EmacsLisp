;;; -*- lexical-binding: t; -*-
;;;; 
;;;; AllBinary Open License Version 1 
;;;; Copyright (c) 2026 AllBinary 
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
;;;; package org.allbinary.business.user.role

(defclass BasicUserRoles (JObject)
  ((f_roleVector :initform nil)))

(defvar BasicUserRoles.jcell_instance :jnone)
(defun BasicUserRoles.jstatic_instance ()
  (when (eq BasicUserRoles.jcell_instance :jnone) (setq BasicUserRoles.jcell_instance nil) (setq BasicUserRoles.jcell_instance (BasicUserRoles.jnew_0)))
  BasicUserRoles.jcell_instance)
(defun BasicUserRoles.jset_instance (value) (setq BasicUserRoles.jcell_instance value))
(gv-define-simple-setter BasicUserRoles.jstatic_instance BasicUserRoles.jset_instance)

(defun BasicUserRoles.jnew_0 ()
  (let ((this (make-instance 'BasicUserRoles)))
    (BasicUserRoles.jinit_0 this)
    this))

(defun BasicUserRoles.jinit_0 (this)
    (setf (slot-value this 'f_roleVector) (BasicArrayListD.jnew_0))
  this)

    
(defun BasicUserRoles.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (BasicUserRoles.jstatic_instance)))))

    
(unless (fboundp 'jm_getRole_1) (cl-defgeneric jm_getRole_1 (this p1)))
(cl-defmethod jm_getRole_1 ((this BasicUserRoles) l_role)
  (let (l_roleVector l_size l_userRole l_index)
    (cl-block jreturn
        (setf l_roleVector (jm_getAll_0 this))
        (setf l_size (jm_size_0 l_roleVector))
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index l_size)
                (cl-block jcontinue
            (setf l_userRole (jm_get_1 l_roleVector l_index))
            (if (= (JR.compareTo l_role (jm_toString_0 l_userRole)) 0)
                (progn
                (cl-return-from jreturn l_userRole))))
                (setf l_index (JR.i32 (+ l_index 1))))))
        (JR.throw (JR.newException "Exception" "Unable to get role - Unknown Role")))))

    
(unless (fboundp 'jm_getAll_0) (cl-defgeneric jm_getAll_0 (this)))
(cl-defmethod jm_getAll_0 ((this BasicUserRoles))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_roleVector)))))


(JR.classPackage "BasicUserRoles" "org.allbinary.business.user.role")

