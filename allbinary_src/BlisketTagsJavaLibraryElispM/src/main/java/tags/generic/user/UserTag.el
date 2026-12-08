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
;;;; package tags.generic.user

(defclass UserTag (StoreValidationTransformTag)
  ((f_role :initform nil)))

    
(defun UserTag.jnew_0 ()
  (let ((this (make-instance 'UserTag)))
    (UserTag.jinit_0 this)
    this))

(defun UserTag.jinit_0 (this)
  (JR.superInit "StoreValidationTransformTag" 0 this)
    
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_setRole_1) (cl-defgeneric jm_setRole_1 (this p1)))
(cl-defmethod jm_setRole_1 ((this UserTag) l_value)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_role) l_value)
        (jm_put_2 (jm_getPropertiesHashMap_0 this) (UserRoleData.jstatic_NAME) (JR.lexicalField this 'f_role)))))

    
(unless (fboundp 'jm_doStartTag_0) (cl-defgeneric jm_doStartTag_0 (this)))
(cl-defmethod jm_doStartTag_0 ((this UserTag))
  (let ()
    (cl-block jreturn
        (condition-case jcaught (progn
            (if (not (null (jm_getCommand_0 this)))
                (progn
                (if (= (jm_compareTo_1 (jm_getCommand_0 this) (JR.concat (GLOBALS2.jstatic_EDIT) (GLOBALS2.jstatic_EDIT))) 0)
                    (progn
                    (jm_setName_1 this "Edit Session Validation User View - i.e. User Profile Edit")
                    (jm_setObjectFile_1 this "views.generic.user.EditValidationView")))
                (if (= (jm_compareTo_1 (jm_getCommand_0 this) (GLOBALS2.jstatic_NEW)) 0)
                    (progn
                    (jm_setName_1 this "New User View")
                    (jm_setObjectFile_1 this "views.generic.user.NewUserView"))
                    (if (= (jm_compareTo_1 (jm_getCommand_0 this) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_INSERT)) 0)
                    (progn
                    (jm_setName_1 this "Add Validation User View")
                    (jm_setObjectFile_1 this "views.generic.user.AddValidationUserView"))
                    (if (= (jm_compareTo_1 (jm_getCommand_0 this) (GLOBALS2.jstatic_VIEW)) 0)
                    (progn
                    (jm_setName_1 this "Validation User View")
                    (jm_setObjectFile_1 this "views.generic.user.ViewValidationUserView"))
                    (if (= (jm_compareTo_1 (jm_getCommand_0 this) (GLOBALS2.jstatic_EDIT)) 0)
                    (progn
                    (jm_setName_1 this "Validation User View")
                    (jm_setObjectFile_1 this "views.generic.user.EditValidationUserView"))
                    (if (= (jm_compareTo_1 (jm_getCommand_0 this) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_UPDATE)) 0)
                    (progn
                    (jm_setName_1 this "Update Validation User View")
                    (jm_setObjectFile_1 this "views.generic.user.UpdateValidationUserView"))
                    (if (= (jm_compareTo_1 (jm_getCommand_0 this) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_DELETE)) 0)
                    (progn
                    (jm_setName_1 this "Delete Validation User View")
                    (jm_setObjectFile_1 this "views.generic.user.DeleteValidationUserView"))
                    (if (= (jm_compareTo_1 (jm_getCommand_0 this) (GLOBALS2.jstatic_BACKUP)) 0)
                    (progn
                    (JR.throw (JR.newException "Exception" "View not implemented")))
                    (if (= (jm_compareTo_1 (jm_getCommand_0 this) (GLOBALS2.jstatic_RESTORE)) 0)
                    (progn
                    (JR.throw (JR.newException "Exception" "View not implemented")))
                    (if (= (jm_compareTo_1 (jm_getCommand_0 this) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_DROP)) 0)
                    (progn
                    (JR.throw (JR.newException "Exception" "View not implemented")))
                    (if (= (jm_compareTo_1 (jm_getCommand_0 this) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_CREATE)) 0)
                    (progn
                    (JR.throw (JR.newException "Exception" "View not implemented")))
                    (progn
                    (JR.throw (JR.newException "Exception" (JR.concat "No Such View Command: " (JR.str (jm_getCommand_0 this))))))))))))))))
                (cl-return-from jreturn (JR.superCall (quote StoreValidationTransformTag) (function jm_doStartTag_0) this))))
            (JR.throw (JR.newException "Exception" "Command Null"))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (AbResponseHandler.jm_sendJspTagRedirect_2 (JR.lexicalField this 'f_pageContext) l_e)
            (cl-return-from jreturn (StoreValidationTransformTag.jstatic_SKIP_BODY)))) (t (signal (car jcaught) (cdr jcaught)))))))))
(JR.inheritStatics "UserTag" "StoreValidationTransformTag")


(JR.classPackage "UserTag" "tags.generic.user")

