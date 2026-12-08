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
;;;; package org.allbinary.gui.swing.workers

(defclass JListSwingWorker (SwingWorker)
  ((f_jList :initform nil)
   (f_listModel :initform nil)))

    
(defun JListSwingWorker.jnew_2 (l_jList l_listModel)
  (let ((this (make-instance 'JListSwingWorker)))
    (JListSwingWorker.jinit_2 this l_jList l_listModel)
    this))

(defun JListSwingWorker.jinit_2 (this l_jList l_listModel)
  (JR.superInit "SwingWorker" 0 this)
    
    
  (let ()
    (cl-block jreturn
        (jm_setJList_1 this l_jList)
        (jm_setListModel_1 this l_listModel)))
  this)

    
(unless (fboundp 'jm_doInBackground_0) (cl-defgeneric jm_doInBackground_0 (this)))
(cl-defmethod jm_doInBackground_0 ((this JListSwingWorker))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn nil))))

    
(unless (fboundp 'jm_done_0) (cl-defgeneric jm_done_0 (this)))
(cl-defmethod jm_done_0 ((this JListSwingWorker))
  (let ()
    (cl-block jreturn
        (jm_setModel_1 (jm_getJList_0 this) (jm_getListModel_0 this)))))

    
(unless (fboundp 'jm_getJList_0) (cl-defgeneric jm_getJList_0 (this)))
(cl-defmethod jm_getJList_0 ((this JListSwingWorker))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_jList)))))

    
(unless (fboundp 'jm_setJList_1) (cl-defgeneric jm_setJList_1 (this p1)))
(cl-defmethod jm_setJList_1 ((this JListSwingWorker) l_jList)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_jList) l_jList))))

    
(unless (fboundp 'jm_getListModel_0) (cl-defgeneric jm_getListModel_0 (this)))
(cl-defmethod jm_getListModel_0 ((this JListSwingWorker))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_listModel)))))

    
(unless (fboundp 'jm_setListModel_1) (cl-defgeneric jm_setListModel_1 (this p1)))
(cl-defmethod jm_setListModel_1 ((this JListSwingWorker) l_listModel)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_listModel) l_listModel))))
(JR.inheritStatics "JListSwingWorker" "SwingWorker")


(JR.classPackage "JListSwingWorker" "org.allbinary.gui.swing.workers")

