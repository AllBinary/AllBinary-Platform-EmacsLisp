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
;;;; package views.generic.address

(defclass StatesView (JObject)
  ((f_logUtil :initform nil)
   (f_commonStrings :initform nil)))

(JR.registerInterfaces (quote StatesView) (quote (DomNodeInterface )))

    
(defun StatesView.jnew_0 ()
  (let ((this (make-instance 'StatesView)))
    (StatesView.jinit_0 this)
    this))

(defun StatesView.jinit_0 (this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_commonStrings) (CommonStrings.jm_getInstance_0))
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_toXmlNode_1) (cl-defgeneric jm_toXmlNode_1 (this p1)))
(cl-defmethod jm_toXmlNode_1 ((this StatesView) l_document)
  (let (l_node l_statesFile l_lineReader l_option)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_node (jm_createElement_1 l_document (StreetAddressData.jstatic_STATES)))
            (setf l_statesFile (JR.concat (JR.concat (URLGLOBALS.jm_getMainPath_0) (slot-value (FREEBLISKET_PATH_GLOBALS.jm_getInstance_0) 'f_LINEDATAPATH)) "states.txt"))
            (setf l_lineReader (LineReader.jnew_1 l_statesFile))
            (cl-block jbreak (while (jm_hasNext_0 l_lineReader)
                    (cl-block jcontinue
                (setf l_option (jm_next_0 l_lineReader))
                (jm_appendChild_1 l_node (ModDomHelper.jm_createNameValueNodes_3 l_document (StreetAddressData.jstatic_STATE) l_option)))))
            (cl-return-from jreturn l_node)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLLOGGING))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_FAILURE) this "toXmlNode" l_e)))
            (cl-return-from jreturn nil))) (t (signal (car jcaught) (cdr jcaught)))))))))
(JR.inheritStatics "StatesView" "DomNodeInterface")


(JR.classPackage "StatesView" "views.generic.address")

