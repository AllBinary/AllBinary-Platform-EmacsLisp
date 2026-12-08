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
;;;; package tags.admin

(defclass DateRangeOrderHistoryTag (StoreValidationTransformTag)
  ((f_logUtil :initform nil)
   (f_status :initform nil)))

    
(defun DateRangeOrderHistoryTag.jnew_0 ()
  (let ((this (make-instance 'DateRangeOrderHistoryTag)))
    (DateRangeOrderHistoryTag.jinit_0 this)
    this))

(defun DateRangeOrderHistoryTag.jinit_0 (this)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "StoreValidationTransformTag" 0 this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
     nil)))
  this)

    
(unless (fboundp 'jm_setStatus_1) (cl-defgeneric jm_setStatus_1 (this p1)))
(cl-defmethod jm_setStatus_1 ((this DateRangeOrderHistoryTag) l_value)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_status) l_value))))

    
(unless (fboundp 'jm_doStartTag_0) (cl-defgeneric jm_doStartTag_0 (this)))
(cl-defmethod jm_doStartTag_0 ((this DateRangeOrderHistoryTag))
  (let ()
    (cl-block jreturn
        (condition-case jcaught (progn
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_JSPTAG))
                (progn
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) "Tag Start" this (slot-value (JR.lexicalField this 'f_tagStrings) 'f_DO_START_TAG))))
            (jm_setName_1 this "Range Order History View")
            (jm_setObjectFile_1 this "views.admin.orderhistory.DateRangeOrderHistoryView")
            (if (not (null (jm_getCommand_0 this)))
                (progn
                (if (= (jm_compareTo_1 (jm_getCommand_0 this) (GLOBALS2.jstatic_VIEW)) 0)
                    (progn
                    nil)
                    (progn
                    (JR.throw (JR.newException "Exception" (JR.concat "No Such View Command: " (JR.str (jm_getCommand_0 this)))))))
                (cl-return-from jreturn (JR.superCall (quote StoreValidationTransformTag) (function jm_doStartTag_0) this))))
            (JR.throw (JR.newException "Exception" "Command Null"))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (AbResponseHandler.jm_sendJspTagRedirect_2 (JR.lexicalField this 'f_pageContext) l_e)
            (cl-return-from jreturn (StoreValidationTransformTag.jstatic_SKIP_BODY)))) (t (signal (car jcaught) (cdr jcaught)))))))))
(JR.inheritStatics "DateRangeOrderHistoryTag" "StoreValidationTransformTag")


(JR.classPackage "DateRangeOrderHistoryTag" "tags.admin")

