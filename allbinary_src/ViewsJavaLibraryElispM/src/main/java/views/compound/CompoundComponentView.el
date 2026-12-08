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
;;;; package views.compound

(defclass CompoundComponentView (HttpStoreComponentView)
  ((f_logUtil :initform nil)))

    
(defun CompoundComponentView.jnew_1 (l_transformInfoInterface)
  (let ((this (make-instance 'CompoundComponentView)))
    (CompoundComponentView.jinit_1 this l_transformInfoInterface)
    this))

(defun CompoundComponentView.jinit_1 (this l_transformInfoInterface)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "HttpStoreComponentView" 1 this l_transformInfoInterface)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0)) nil)))
  this)

    
(unless (fboundp 'jm_view_0) (cl-defgeneric jm_view_0 (this)))
(cl-defmethod jm_view_0 ((this CompoundComponentView))
  (let (l_success l_result)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_success (XmlDocumentHelper.jm_toString_1 (jm_getDoc_0 this)))
            (setf l_result (jm_translate_1 (CompoundTransform.jnew_1 (jm_getTransformInfoInterface_0 this)) l_success))
            (cl-return-from jreturn l_result)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_TAGHELPERERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "view()" l_e)))
            (JR.throw l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))
(JR.inheritStatics "CompoundComponentView" "HttpStoreComponentView")


(JR.classPackage "CompoundComponentView" "views.compound")

