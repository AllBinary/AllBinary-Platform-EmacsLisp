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
;;;; package taghelpers

(defclass ViewHelper (JObject)
  ((f_logUtil :initform nil)
   (f_commonStrings :initform nil)
   (f_abeClientInformation :initform nil)
   (f_componentInterface :initform nil)
   (f_NO_TYPE :initform 0)))

(JR.registerInterfaces (quote ViewHelper) (quote (TransformInterface )))

    
(defun ViewHelper.jnew_2 (l_hashMap l_pageContext)
  (let ((this (make-instance 'ViewHelper)))
    (ViewHelper.jinit_2 this l_hashMap l_pageContext)
    this))

(defun ViewHelper.jinit_2 (this l_hashMap l_pageContext)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_commonStrings) (CommonStrings.jm_getInstance_0))
    (setf (slot-value this 'f_abeClientInformation) (ServiceClientInformationInterfaceFactory.jm_getInstance_0))
    
    (setf (slot-value this 'f_NO_TYPE) 0)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_componentInterface) (jm_getInstance_3 (TransformFactory.jm_getInstance_0) (JR.lexicalField this 'f_abeClientInformation) l_hashMap l_pageContext))))
  this)

    
(unless (fboundp 'jm_getTypeId_0) (cl-defgeneric jm_getTypeId_0 (this)))
(cl-defmethod jm_getTypeId_0 ((this ViewHelper))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_NO_TYPE)))))

    
(unless (fboundp 'jm_view_0) (cl-defgeneric jm_view_0 (this)))
(cl-defmethod jm_view_0 ((this ViewHelper))
  (let (l_error)
    (cl-block jreturn
        (condition-case jcaught (progn
            (cl-return-from jreturn (jm_view_0 (JR.lexicalField this 'f_componentInterface)))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (setf l_error "Failed to View: ")
            (if (not (null (JR.lexicalField this 'f_componentInterface)))
                (progn
                (setf l_error (JR.concat l_error (JR.str (JR.className (JR.lexicalField this 'f_componentInterface))))))
                (progn
                (setf l_error (JR.concat l_error (JR.str "Unknown")))))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLTAGSERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "view()" l_e)))
            (JR.throw l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_toXmlDoc_0) (cl-defgeneric jm_toXmlDoc_0 (this)))
(cl-defmethod jm_toXmlDoc_0 ((this ViewHelper))
  (let (l_error)
    (cl-block jreturn
        (condition-case jcaught (progn
            (JR.throw (JR.newException "Exception" (JR.concat "Hmm: " (JR.str (jm_getDoc_0 (jm_getTransformDocumentInterface_0 (JR.lexicalField this 'f_componentInterface)))))))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (setf l_error "Failed to View: ")
            (if (not (null (JR.lexicalField this 'f_componentInterface)))
                (progn
                (setf l_error (JR.concat l_error (JR.str (JR.className (JR.lexicalField this 'f_componentInterface))))))
                (progn
                (setf l_error (JR.concat l_error (JR.str "Unknown")))))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLTAGSERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "view()" l_e)))
            (JR.throw l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_getViewObject_0) (cl-defgeneric jm_getViewObject_0 (this)))
(cl-defmethod jm_getViewObject_0 ((this ViewHelper))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_componentInterface)))))

    
(unless (fboundp 'jm_getTransformInfoInterface_0) (cl-defgeneric jm_getTransformInfoInterface_0 (this)))
(cl-defmethod jm_getTransformInfoInterface_0 ((this ViewHelper))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_getTransformInfoInterface_0 (JR.lexicalField this 'f_componentInterface))))))

    
(unless (fboundp 'jm_getTransformDocumentInterface_0) (cl-defgeneric jm_getTransformDocumentInterface_0 (this)))
(cl-defmethod jm_getTransformDocumentInterface_0 ((this ViewHelper))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn nil))))

    
(unless (fboundp 'jm_setTransformDocumentInterface_1) (cl-defgeneric jm_setTransformDocumentInterface_1 (this p1)))
(cl-defmethod jm_setTransformDocumentInterface_1 ((this ViewHelper) l_viewDocumentInterface)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn))))
(JR.inheritStatics "ViewHelper" "TransformInterface")


(JR.classPackage "ViewHelper" "taghelpers")

