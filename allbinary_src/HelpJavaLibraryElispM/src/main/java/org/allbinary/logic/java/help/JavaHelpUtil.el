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
;;;; package org.allbinary.logic.java.help

(defclass JavaHelpUtil (JObject)
  ((f_logUtil :initform nil)
   (f_point :initform nil)
   (f_dimension :initform nil)
   (f_contextSensitiveHelpActionEvent :initform nil)
   (f_commonStrings :initform nil)))

(defvar JavaHelpUtil.jcell_instance :jnone)
(defun JavaHelpUtil.jstatic_instance ()
  (when (eq JavaHelpUtil.jcell_instance :jnone) (setq JavaHelpUtil.jcell_instance nil) (setq JavaHelpUtil.jcell_instance (JavaHelpUtil.jnew_0)))
  JavaHelpUtil.jcell_instance)
(defun JavaHelpUtil.jset_instance (value) (setq JavaHelpUtil.jcell_instance value))
(gv-define-simple-setter JavaHelpUtil.jstatic_instance JavaHelpUtil.jset_instance)

    
(defun JavaHelpUtil.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JavaHelpUtil.jstatic_instance)))))

    
(defun JavaHelpUtil.jnew_0 ()
  (let ((this (make-instance 'JavaHelpUtil)))
    (JavaHelpUtil.jinit_0 this)
    this))

(defun JavaHelpUtil.jinit_0 (this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_point) (Point.jnew_2 0 0))
    (setf (slot-value this 'f_dimension) (Dimension.jnew_2 640 480))
    (setf (slot-value this 'f_contextSensitiveHelpActionEvent) (ActionEvent.jnew_3 (JLabel.jnew_0) (ActionEvent.jstatic_ACTION_FIRST) nil))
    (setf (slot-value this 'f_commonStrings) (CommonStrings.jm_getInstance_0))
  (let ()
    (cl-block jreturn nil))
  this)

    
(JR.defmethod jm_getHelpSet_1 ((this JavaHelpUtil) l_filePath)
  (JR.overload (list
    (list (lambda ( l_filePath) 
  (let (l_helpSetURI l_helpSetURL)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_helpSetURI (jm_toURI_0 (File.jnew_1 l_filePath)))
            (setf l_helpSetURL (jm_toURL_0 l_helpSetURI))
            (cl-return-from jreturn (jm_getHelpSet_1 this l_helpSetURL))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) (JavaHelpUtil.jm_getInstance_0) "set" l_e)
            (cl-return-from jreturn nil))) (t (signal (car jcaught) (cdr jcaught))))))))) (list "S"))
    (list (lambda ( l_url) 
  (let ()
    (cl-block jreturn
        (condition-case jcaught (progn
            (cl-return-from jreturn (HelpSet.jnew_2 nil l_url))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) (JavaHelpUtil.jm_getInstance_0) "set" l_e)
            (cl-return-from jreturn nil))) (t (signal (car jcaught) (cdr jcaught))))))))) (list "L:URL"))) l_filePath))

    
    
(unless (fboundp 'jm_show_1) (cl-defgeneric jm_show_1 (this p1)))
(cl-defmethod jm_show_1 ((this JavaHelpUtil) l_helpSet)
  (let (l_helpBroker)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_helpBroker (jm_createHelpBroker_0 l_helpSet))
            (jm_setLocation_1 l_helpBroker (JR.lexicalField this 'f_point))
            (jm_setSize_1 l_helpBroker (JR.lexicalField this 'f_dimension))
            (jm_actionPerformed_1 (let ((*JR.enclosingInstance* this)) (CSH_DisplayHelpFromSource.jnew_1 l_helpBroker)) (JR.lexicalField this 'f_contextSensitiveHelpActionEvent))
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) "CSH Action" (JavaHelpUtil.jm_getInstance_0) "show")) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) (JavaHelpUtil.jm_getInstance_0) "show" l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(defun JavaHelpUtil.jm_main_1 (l_args)
  (let (l_javaHelpUtil)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_javaHelpUtil (JavaHelpUtil.jm_getInstance_0))
            (jm_show_1 l_javaHelpUtil (jm_getHelpSet_1 l_javaHelpUtil "G:/mnt/bc/mydev/working/automation/InputAutomationJavaApplication/AllBinaryInputAutomationHelp/AllBinaryInputAutomation.hs"))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            nil)) (t (signal (car jcaught) (cdr jcaught)))))))))


(JR.classPackage "JavaHelpUtil" "org.allbinary.logic.java.help")

