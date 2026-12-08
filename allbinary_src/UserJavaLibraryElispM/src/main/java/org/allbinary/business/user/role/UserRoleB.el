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
;;;; package org.allbinary.business.user.role

(defclass UserRoleB (UserRole)
  ())

(defvar UserRoleB.jcell_roleVector :jnone)
(defun UserRoleB.jstatic_roleVector ()
  (when (eq UserRoleB.jcell_roleVector :jnone) (setq UserRoleB.jcell_roleVector nil) (setq UserRoleB.jcell_roleVector (BasicArrayListD.jnew_0)))
  UserRoleB.jcell_roleVector)
(defun UserRoleB.jset_roleVector (value) (setq UserRoleB.jcell_roleVector value))
(gv-define-simple-setter UserRoleB.jstatic_roleVector UserRoleB.jset_roleVector)

    
(defun UserRoleB.jnew_2 (l_aBasicUserRole l_aUserFactoryInterface)
  (let ((this (make-instance 'UserRoleB)))
    (UserRoleB.jinit_2 this l_aBasicUserRole l_aUserFactoryInterface)
    this))

(defun UserRoleB.jinit_2 (this l_aBasicUserRole l_aUserFactoryInterface)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "UserRole" 2 this l_aBasicUserRole l_aUserFactoryInterface) nil)
        (jm_add_1 (UserRoleB.jstatic_roleVector) this)))
  this)

    
(defun UserRoleB.jm_getRole_1 (l_role)
  (let (l_roleVector l_size l_userRole l_index)
    (cl-block jreturn
        (UserRoleFactory.jm_getInstance_0)
        (if (not (jm_isEmpty_1 (StringValidationUtil.jm_getInstance_0) l_role))
            (progn
            (setf l_roleVector (UserRoleB.jm_getAll_0))
            (setf l_size (jm_size_0 l_roleVector))
            (progn
                (setf l_index 0)
                (cl-block jbreak (while (< l_index l_size)
                    (cl-block jcontinue
                (setf l_userRole (jm_get_1 l_roleVector l_index))
                (if (= (JR.compareTo l_role (jm_toString_0 l_userRole)) 0)
                    (progn
                    (cl-return-from jreturn l_userRole))))
                    (setf l_index (JR.i32 (+ l_index 1))))))))
        (JR.throw (JR.newException "Exception" (JR.concat "Unable to get role - Unknown Role = " l_role))))))

    
(defun UserRoleB.jm_getAll_0 ()
  (let ()
    (cl-block jreturn
        (UserRoleFactory.jm_getInstance_0)
        (cl-return-from jreturn (UserRoleB.jstatic_roleVector)))))
(JR.inheritStatics "UserRoleB" "UserRole")


(JR.classPackage "UserRoleB" "org.allbinary.business.user.role")

