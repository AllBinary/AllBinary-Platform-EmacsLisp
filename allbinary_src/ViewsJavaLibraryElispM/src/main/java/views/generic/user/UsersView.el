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
;;;; package views.generic.user

(defclass UsersView (HttpStoreComponentView)
  ((f_logUtil :initform nil)
   (f_userVector :initform nil)))

(JR.registerInterfaces (quote UsersView) (quote (DomNodeInterface )))

    
(defun UsersView.jnew_1 (l_transformInfoInterface)
  (let ((this (make-instance 'UsersView)))
    (UsersView.jinit_1 this l_transformInfoInterface)
    this))

(defun UsersView.jinit_1 (this l_transformInfoInterface)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "HttpStoreComponentView" 1 this l_transformInfoInterface)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
     nil)))
  this)

    
(unless (fboundp 'jm_toXmlNode_1) (cl-defgeneric jm_toXmlNode_1 (this p1)))
(cl-defmethod jm_toXmlNode_1 ((this UsersView) l_document)
  (let (l_usersNode l_size l_userInterface l_node l_index)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_usersNode (jm_createElement_1 l_document (UsersData.jstatic_NAME)))
            (setf l_size (jm_size_0 (JR.lexicalField this 'f_userVector)))
            (progn
                (setf l_index 0)
                (cl-block jbreak (while (< l_index l_size)
                    (cl-block jcontinue
                (setf l_userInterface (jm_get_1 (JR.lexicalField this 'f_userVector) l_index))
                (if (not (null l_userInterface))
                    (progn
                    (setf l_node (jm_toXmlNode_1 (UserDomNode.jnew_1 l_userInterface) l_document))
                    (jm_appendChild_1 l_usersNode l_node))
                    (progn
                    (jm_putF_3 (JR.lexicalField this 'f_logUtil) "UserHelper" this "toXmlNode"))))
                    (setf l_index (JR.i32 (+ l_index 1))))))
            (cl-return-from jreturn l_usersNode)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_XSLLOGGINGERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_FAILURE) this "toXmlNode" l_e)))
            (cl-return-from jreturn nil))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_addDomNodeInterfaces_0) (cl-defgeneric jm_addDomNodeInterfaces_0 (this)))
(cl-defmethod jm_addDomNodeInterfaces_0 ((this UsersView))
  (let ()
    (cl-block jreturn
        (jm_addDomNodeInterface_1 this this))))

    
(unless (fboundp 'jm_view_0) (cl-defgeneric jm_view_0 (this)))
(cl-defmethod jm_view_0 ((this UsersView))
  (let ()
    (cl-block jreturn
        (condition-case jcaught (progn
            (jm_addDomNodeInterfaces_0 this)
            (cl-return-from jreturn (JR.superCall (quote HttpStoreComponentView) (function jm_view_0) this))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_TAGHELPERERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "view()" l_e)))
            (JR.throw l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))
(JR.inheritStatics "UsersView" "HttpStoreComponentView")
(JR.inheritStatics "UsersView" "DomNodeInterface")


(JR.classPackage "UsersView" "views.generic.user")

