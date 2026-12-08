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
;;;; package org.allbinary.graphics.j2me

(defclass MyFrame (JFrame)
  ((f_logUtil :initform nil)
   (f_commonStrings :initform nil)
   (f_guiLog :initform nil)
   (f_xslHelper :initform nil)
   (f_JAVA_TEMPLATE :initform nil)
   (f_SAVEEXTENSION :initform nil)
   (f_JAVAEXTENSION :initform nil)
   (f_fileJDialog :initform nil)
   (f_rotateJDialog :initform nil)
   (f_animateJButton :initform nil)
   (f_autoDamageJMenuItem :initform nil)
   (f_autoExplodeJMenuItem :initform nil)
   (f_autoGrowJMenuItem :initform nil)
   (f_autoRotateGenerationJMenuItem :initform nil)
   (f_autoSheildMenuItem :initform nil)
   (f_autoShrinkJMenuItem :initform nil)
   (f_centerJMenuItem :initform nil)
   (f_copyJMenuItem1 :initform nil)
   (f_exitJMenuItem :initform nil)
   (f_explodeAllJMenuItem :initform nil)
   (f_exportJMenuItem1 :initform nil)
   (f_fileJMenu :initform nil)
   (f_frameJMenu :initform nil)
   (f_generateJMenu :initform nil)
   (f_insertAfterJMenuItem :initform nil)
   (f_insertBeforeJMenuItem :initform nil)
   (f_jButton1 :initform nil)
   (f_jButton2 :initform nil)
   (f_jButton3 :initform nil)
   (f_jButton4 :initform nil)
   (f_jButton41 :initform nil)
   (f_jButton5 :initform nil)
   (f_jMenu1 :initform nil)
   (f_jMenuItem1 :initform nil)
   (f_jPanel1 :initform nil)
   (f_jTabbedPane :initform nil)
   (f_jToolBar1 :initform nil)
   (f_mainJPanel :initform nil)
   (f_menuJMenuBar :initform nil)
   (f_newJMenuItem :initform nil)
   (f_nextFrameJMenuItem :initform nil)
   (f_objectJMenu :initform nil)
   (f_openJButton :initform nil)
   (f_openJMenuItem :initform nil)
   (f_playJButton :initform nil)
   (f_previousFrameJMenuItem :initform nil)
   (f_removeJMenuItem :initform nil)
   (f_saveAsJMenuItem :initform nil)
   (f_saveJButton :initform nil)
   (f_saveJMenuItem :initform nil)
   (f_statusJPanel :initform nil)
   (f_stopJjButton :initform nil)
   (f_viewJMenu :initform nil)
   (f_zoomInJMenuItem :initform nil)
   (f_zoomOutJMenuItem :initform nil)))

(JR.registerInterfaces (quote MyFrame) (quote (FileJDialogListenerInterface HashMapJDialogListenerInterface KeyListener )))

(defvar MyFrame.jcell_MAXWORKAREAS :jnone)
(defun MyFrame.jstatic_MAXWORKAREAS ()
  (when (eq MyFrame.jcell_MAXWORKAREAS :jnone) (setq MyFrame.jcell_MAXWORKAREAS 0) (setq MyFrame.jcell_MAXWORKAREAS 10))
  MyFrame.jcell_MAXWORKAREAS)
(defun MyFrame.jset_MAXWORKAREAS (value) (setq MyFrame.jcell_MAXWORKAREAS value))
(gv-define-simple-setter MyFrame.jstatic_MAXWORKAREAS MyFrame.jset_MAXWORKAREAS)

(defvar MyFrame.jcell_numberOfWorkAreas :jnone)
(defun MyFrame.jstatic_numberOfWorkAreas ()
  (when (eq MyFrame.jcell_numberOfWorkAreas :jnone) (setq MyFrame.jcell_numberOfWorkAreas 0) (setq MyFrame.jcell_numberOfWorkAreas 0))
  MyFrame.jcell_numberOfWorkAreas)
(defun MyFrame.jset_numberOfWorkAreas (value) (setq MyFrame.jcell_numberOfWorkAreas value))
(gv-define-simple-setter MyFrame.jstatic_numberOfWorkAreas MyFrame.jset_numberOfWorkAreas)

(defvar MyFrame.jcell_PATH :jnone)
(defun MyFrame.jstatic_PATH ()
  (when (eq MyFrame.jcell_PATH :jnone) (setq MyFrame.jcell_PATH nil) (setq MyFrame.jcell_PATH "G:/mnt/bc/mydev/work/graphics/AllBinaryGraphicsJavaApplication"))
  MyFrame.jcell_PATH)
(defun MyFrame.jset_PATH (value) (setq MyFrame.jcell_PATH value))
(gv-define-simple-setter MyFrame.jstatic_PATH MyFrame.jset_PATH)

(defvar MyFrame.jcell_SAVE_PATH :jnone)
(defun MyFrame.jstatic_SAVE_PATH ()
  (when (eq MyFrame.jcell_SAVE_PATH :jnone) (setq MyFrame.jcell_SAVE_PATH nil) (setq MyFrame.jcell_SAVE_PATH (JR.concat (MyFrame.jstatic_PATH) "/save")))
  MyFrame.jcell_SAVE_PATH)
(defun MyFrame.jset_SAVE_PATH (value) (setq MyFrame.jcell_SAVE_PATH value))
(gv-define-simple-setter MyFrame.jstatic_SAVE_PATH MyFrame.jset_SAVE_PATH)

(defvar MyFrame.jcell_TEMPLATE_EXPORT_PATH :jnone)
(defun MyFrame.jstatic_TEMPLATE_EXPORT_PATH ()
  (when (eq MyFrame.jcell_TEMPLATE_EXPORT_PATH :jnone) (setq MyFrame.jcell_TEMPLATE_EXPORT_PATH nil) (setq MyFrame.jcell_TEMPLATE_EXPORT_PATH (JR.concat (MyFrame.jstatic_PATH) "/templates/export")))
  MyFrame.jcell_TEMPLATE_EXPORT_PATH)
(defun MyFrame.jset_TEMPLATE_EXPORT_PATH (value) (setq MyFrame.jcell_TEMPLATE_EXPORT_PATH value))
(gv-define-simple-setter MyFrame.jstatic_TEMPLATE_EXPORT_PATH MyFrame.jset_TEMPLATE_EXPORT_PATH)

(defvar MyFrame.jcell_statusJLabel :jnone)
(defun MyFrame.jstatic_statusJLabel ()
  (when (eq MyFrame.jcell_statusJLabel :jnone) (setq MyFrame.jcell_statusJLabel nil) (setq MyFrame.jcell_statusJLabel nil))
  MyFrame.jcell_statusJLabel)
(defun MyFrame.jset_statusJLabel (value) (setq MyFrame.jcell_statusJLabel value))
(gv-define-simple-setter MyFrame.jstatic_statusJLabel MyFrame.jset_statusJLabel)

    
(defun MyFrame.jnew_0 ()
  (let ((this (make-instance 'MyFrame)))
    (MyFrame.jinit_0 this)
    this))

(defun MyFrame.jinit_0 (this)
  (JR.superInit "JFrame" 0 this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_commonStrings) (CommonStrings.jm_getInstance_0))
    (setf (slot-value this 'f_guiLog) (GuiLog.jm_getInstance_0))
    (setf (slot-value this 'f_xslHelper) (XslHelper.jm_getInstance_0))
    (setf (slot-value this 'f_JAVA_TEMPLATE) "svgExport.xsl")
    (setf (slot-value this 'f_SAVEEXTENSION) ".gxml")
    (setf (slot-value this 'f_JAVAEXTENSION) ".javax")
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
  (let ()
    (cl-block jreturn
        (jm_initComponents_0 this)
        (jm_setSize_1 this (Dimension.jnew_2 550 400))
        (jm_setSize_1 (JR.lexicalField this 'f_mainJPanel) (Dimension.jnew_2 550 400))
        (jm_setSize_1 (JR.lexicalField this 'f_jTabbedPane) (Dimension.jnew_2 550 400))
        (setf (JR.lexicalField this 'f_fileJDialog) (FileJDialog.jnew_0))
        (jm_addFinishedListener_1 (JR.lexicalField this 'f_fileJDialog) this)
        (setf (JR.lexicalField this 'f_rotateJDialog) (RotateJDialog.jnew_2 this nil))))
  this)

    
(unless (fboundp 'jm_initComponents_0) (cl-defgeneric jm_initComponents_0 (this)))
(cl-defmethod jm_initComponents_0 ((this MyFrame))
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_jToolBar1) (JToolBar.jnew_0))
        (setf (JR.lexicalField this 'f_jButton2) (JButton.jnew_0))
        (setf (JR.lexicalField this 'f_saveJButton) (JButton.jnew_0))
        (setf (JR.lexicalField this 'f_jButton1) (JButton.jnew_0))
        (setf (JR.lexicalField this 'f_openJButton) (JButton.jnew_0))
        (setf (JR.lexicalField this 'f_jButton3) (JButton.jnew_0))
        (setf (JR.lexicalField this 'f_jButton4) (JButton.jnew_0))
        (setf (JR.lexicalField this 'f_jButton41) (JButton.jnew_0))
        (setf (JR.lexicalField this 'f_jButton5) (JButton.jnew_0))
        (setf (JR.lexicalField this 'f_animateJButton) (JButton.jnew_0))
        (setf (JR.lexicalField this 'f_playJButton) (JButton.jnew_0))
        (setf (JR.lexicalField this 'f_stopJjButton) (JButton.jnew_0))
        (setf (JR.lexicalField this 'f_jPanel1) (JPanel.jnew_0))
        (setf (JR.lexicalField this 'f_mainJPanel) (JPanel.jnew_0))
        (setf (JR.lexicalField this 'f_jTabbedPane) (JTabbedPane.jnew_0))
        (setf (JR.lexicalField this 'f_statusJPanel) (JPanel.jnew_0))
        (setf (MyFrame.jstatic_statusJLabel) (JLabel.jnew_0))
        (setf (JR.lexicalField this 'f_menuJMenuBar) (JMenuBar.jnew_0))
        (setf (JR.lexicalField this 'f_fileJMenu) (JMenu.jnew_0))
        (setf (JR.lexicalField this 'f_newJMenuItem) (JMenuItem.jnew_0))
        (setf (JR.lexicalField this 'f_openJMenuItem) (JMenuItem.jnew_0))
        (setf (JR.lexicalField this 'f_saveJMenuItem) (JMenuItem.jnew_0))
        (setf (JR.lexicalField this 'f_saveAsJMenuItem) (JMenuItem.jnew_0))
        (setf (JR.lexicalField this 'f_exportJMenuItem1) (JMenuItem.jnew_0))
        (setf (JR.lexicalField this 'f_exitJMenuItem) (JMenuItem.jnew_0))
        (setf (JR.lexicalField this 'f_viewJMenu) (JMenu.jnew_0))
        (setf (JR.lexicalField this 'f_zoomInJMenuItem) (JMenuItem.jnew_0))
        (setf (JR.lexicalField this 'f_zoomOutJMenuItem) (JMenuItem.jnew_0))
        (setf (JR.lexicalField this 'f_objectJMenu) (JMenu.jnew_0))
        (setf (JR.lexicalField this 'f_explodeAllJMenuItem) (JMenuItem.jnew_0))
        (setf (JR.lexicalField this 'f_frameJMenu) (JMenu.jnew_0))
        (setf (JR.lexicalField this 'f_previousFrameJMenuItem) (JMenuItem.jnew_0))
        (setf (JR.lexicalField this 'f_nextFrameJMenuItem) (JMenuItem.jnew_0))
        (setf (JR.lexicalField this 'f_removeJMenuItem) (JMenuItem.jnew_0))
        (setf (JR.lexicalField this 'f_copyJMenuItem1) (JMenuItem.jnew_0))
        (setf (JR.lexicalField this 'f_insertAfterJMenuItem) (JMenuItem.jnew_0))
        (setf (JR.lexicalField this 'f_insertBeforeJMenuItem) (JMenuItem.jnew_0))
        (setf (JR.lexicalField this 'f_generateJMenu) (JMenu.jnew_0))
        (setf (JR.lexicalField this 'f_centerJMenuItem) (JMenuItem.jnew_0))
        (setf (JR.lexicalField this 'f_autoDamageJMenuItem) (JMenuItem.jnew_0))
        (setf (JR.lexicalField this 'f_autoExplodeJMenuItem) (JMenuItem.jnew_0))
        (setf (JR.lexicalField this 'f_autoGrowJMenuItem) (JMenuItem.jnew_0))
        (setf (JR.lexicalField this 'f_jMenuItem1) (JMenuItem.jnew_0))
        (setf (JR.lexicalField this 'f_autoRotateGenerationJMenuItem) (JMenuItem.jnew_0))
        (setf (JR.lexicalField this 'f_autoSheildMenuItem) (JMenuItem.jnew_0))
        (setf (JR.lexicalField this 'f_autoShrinkJMenuItem) (JMenuItem.jnew_0))
        (setf (JR.lexicalField this 'f_jMenu1) (JMenu.jnew_0))
        (jm_addWindowListener_1 this (let ((janon (make-instance 'JAnonymous_org_allbinary_graphics_j2me_MyFrame_1))) (setf (slot-value janon 'jcallbacks) (vector (lambda (janonSelf l_evt) 
  (let ()
    (cl-block jreturn
                (jm_exitForm_1 this l_evt)))))) (JR.superInit "WindowAdapter" 0 janon ) janon))
        (jm_setText_1 (JR.lexicalField this 'f_jButton2) "New")
        (jm_addActionListener_1 (JR.lexicalField this 'f_jButton2) (let ((janon (make-instance 'JAnonymous_org_allbinary_graphics_j2me_MyFrame_2))) (setf (slot-value janon 'jcallbacks) (vector (lambda (janonSelf l_evt) 
  (let ()
    (cl-block jreturn
                (jm_jButton2ActionPerformed_1 this l_evt)))))) (JR.superInit "ActionListener" 0 janon ) janon))
        (jm_add_1 (JR.lexicalField this 'f_jToolBar1) (JR.lexicalField this 'f_jButton2))
        (jm_setText_1 (JR.lexicalField this 'f_saveJButton) "Save")
        (jm_addActionListener_1 (JR.lexicalField this 'f_saveJButton) (let ((janon (make-instance 'JAnonymous_org_allbinary_graphics_j2me_MyFrame_3))) (setf (slot-value janon 'jcallbacks) (vector (lambda (janonSelf l_evt) 
  (let ()
    (cl-block jreturn
                (jm_saveJButtonActionPerformed_1 this l_evt)))))) (JR.superInit "ActionListener" 0 janon ) janon))
        (jm_add_1 (JR.lexicalField this 'f_jToolBar1) (JR.lexicalField this 'f_saveJButton))
        (jm_setText_1 (JR.lexicalField this 'f_jButton1) "Export")
        (jm_addActionListener_1 (JR.lexicalField this 'f_jButton1) (let ((janon (make-instance 'JAnonymous_org_allbinary_graphics_j2me_MyFrame_4))) (setf (slot-value janon 'jcallbacks) (vector (lambda (janonSelf l_evt) 
  (let ()
    (cl-block jreturn
                (jm_jButton1ActionPerformed_1 this l_evt)))))) (JR.superInit "ActionListener" 0 janon ) janon))
        (jm_add_1 (JR.lexicalField this 'f_jToolBar1) (JR.lexicalField this 'f_jButton1))
        (jm_setText_1 (JR.lexicalField this 'f_openJButton) "Open")
        (jm_addActionListener_1 (JR.lexicalField this 'f_openJButton) (let ((janon (make-instance 'JAnonymous_org_allbinary_graphics_j2me_MyFrame_5))) (setf (slot-value janon 'jcallbacks) (vector (lambda (janonSelf l_evt) 
  (let ()
    (cl-block jreturn
                (jm_openJButtonActionPerformed_1 this l_evt)))))) (JR.superInit "ActionListener" 0 janon ) janon))
        (jm_add_1 (JR.lexicalField this 'f_jToolBar1) (JR.lexicalField this 'f_openJButton))
        (jm_setText_1 (JR.lexicalField this 'f_jButton3) "Copy")
        (jm_add_1 (JR.lexicalField this 'f_jToolBar1) (JR.lexicalField this 'f_jButton3))
        (jm_setText_1 (JR.lexicalField this 'f_jButton4) "Insert Before")
        (jm_add_1 (JR.lexicalField this 'f_jToolBar1) (JR.lexicalField this 'f_jButton4))
        (jm_setText_1 (JR.lexicalField this 'f_jButton41) "Insert After")
        (jm_add_1 (JR.lexicalField this 'f_jToolBar1) (JR.lexicalField this 'f_jButton41))
        (jm_setText_1 (JR.lexicalField this 'f_jButton5) "Delete")
        (jm_add_1 (JR.lexicalField this 'f_jToolBar1) (JR.lexicalField this 'f_jButton5))
        (jm_setText_1 (JR.lexicalField this 'f_animateJButton) "AnimateEdit")
        (jm_add_1 (JR.lexicalField this 'f_jToolBar1) (JR.lexicalField this 'f_animateJButton))
        (jm_setText_1 (JR.lexicalField this 'f_playJButton) "Play")
        (jm_addMouseListener_1 (JR.lexicalField this 'f_playJButton) (let ((janon (make-instance 'JAnonymous_org_allbinary_graphics_j2me_MyFrame_6))) (setf (slot-value janon 'jcallbacks) (vector (lambda (janonSelf l_evt) 
  (let ()
    (cl-block jreturn
                (jm_playJButtonMousePressed_1 this l_evt)))))) (JR.superInit "MouseAdapter" 0 janon ) janon))
        (jm_add_1 (JR.lexicalField this 'f_jToolBar1) (JR.lexicalField this 'f_playJButton))
        (jm_setText_1 (JR.lexicalField this 'f_stopJjButton) "Stop")
        (jm_addMouseListener_1 (JR.lexicalField this 'f_stopJjButton) (let ((janon (make-instance 'JAnonymous_org_allbinary_graphics_j2me_MyFrame_7))) (setf (slot-value janon 'jcallbacks) (vector (lambda (janonSelf l_evt) 
  (let ()
    (cl-block jreturn
                (jm_stopJjButtonMousePressed_1 this l_evt)))))) (JR.superInit "MouseAdapter" 0 janon ) janon))
        (jm_add_1 (JR.lexicalField this 'f_jToolBar1) (JR.lexicalField this 'f_stopJjButton))
        (jm_add_2 (jm_getContentPane_0 this) (JR.lexicalField this 'f_jToolBar1) (BorderLayout.jstatic_NORTH))
        (jm_setLayout_1 (JR.lexicalField this 'f_jPanel1) (GridLayout.jnew_2 1 0))
        (jm_setLayout_1 (JR.lexicalField this 'f_mainJPanel) (GridLayout.jnew_2 1 0))
        (jm_setMinimumSize_1 (JR.lexicalField this 'f_jTabbedPane) (Dimension.jnew_2 550 400))
        (jm_addChangeListener_1 (JR.lexicalField this 'f_jTabbedPane) (let ((janon (make-instance 'JAnonymous_org_allbinary_graphics_j2me_MyFrame_8))) (setf (slot-value janon 'jcallbacks) (vector (lambda (janonSelf l_evt) 
  (let ()
    (cl-block jreturn
                (jm_jTabbedPaneStateChanged_1 this l_evt)))))) (JR.superInit "ChangeListener" 0 janon ) janon))
        (jm_add_1 (JR.lexicalField this 'f_mainJPanel) (JR.lexicalField this 'f_jTabbedPane))
        (jm_add_1 (JR.lexicalField this 'f_jPanel1) (JR.lexicalField this 'f_mainJPanel))
        (jm_add_2 (jm_getContentPane_0 this) (JR.lexicalField this 'f_jPanel1) (BorderLayout.jstatic_CENTER))
        (jm_setLayout_1 (JR.lexicalField this 'f_statusJPanel) (GridLayout.jnew_2 1 0))
        (jm_setText_1 (MyFrame.jstatic_statusJLabel) "Status Bar")
        (jm_add_1 (JR.lexicalField this 'f_statusJPanel) (MyFrame.jstatic_statusJLabel))
        (jm_add_2 (jm_getContentPane_0 this) (JR.lexicalField this 'f_statusJPanel) (BorderLayout.jstatic_SOUTH))
        (jm_setText_1 (JR.lexicalField this 'f_fileJMenu) "File")
        (jm_addActionListener_1 (JR.lexicalField this 'f_fileJMenu) (let ((janon (make-instance 'JAnonymous_org_allbinary_graphics_j2me_MyFrame_9))) (setf (slot-value janon 'jcallbacks) (vector (lambda (janonSelf l_evt) 
  (let ()
    (cl-block jreturn
                (jm_fileJMenuActionPerformed_1 this l_evt)))))) (JR.superInit "ActionListener" 0 janon ) janon))
        (jm_setText_1 (JR.lexicalField this 'f_newJMenuItem) "New")
        (jm_addActionListener_1 (JR.lexicalField this 'f_newJMenuItem) (let ((janon (make-instance 'JAnonymous_org_allbinary_graphics_j2me_MyFrame_10))) (setf (slot-value janon 'jcallbacks) (vector (lambda (janonSelf l_evt) 
  (let ()
    (cl-block jreturn
                (jm_newJMenuItemActionPerformed_1 this l_evt)))))) (JR.superInit "ActionListener" 0 janon ) janon))
        (jm_add_1 (JR.lexicalField this 'f_fileJMenu) (JR.lexicalField this 'f_newJMenuItem))
        (jm_setText_1 (JR.lexicalField this 'f_openJMenuItem) "Open")
        (jm_addActionListener_1 (JR.lexicalField this 'f_openJMenuItem) (let ((janon (make-instance 'JAnonymous_org_allbinary_graphics_j2me_MyFrame_11))) (setf (slot-value janon 'jcallbacks) (vector (lambda (janonSelf l_evt) 
  (let ()
    (cl-block jreturn
                (jm_openJMenuItemActionPerformed_1 this l_evt)))))) (JR.superInit "ActionListener" 0 janon ) janon))
        (jm_add_1 (JR.lexicalField this 'f_fileJMenu) (JR.lexicalField this 'f_openJMenuItem))
        (jm_setText_1 (JR.lexicalField this 'f_saveJMenuItem) "Save")
        (jm_addMouseListener_1 (JR.lexicalField this 'f_saveJMenuItem) (let ((janon (make-instance 'JAnonymous_org_allbinary_graphics_j2me_MyFrame_12))) (setf (slot-value janon 'jcallbacks) (vector (lambda (janonSelf l_evt) 
  (let ()
    (cl-block jreturn
                (jm_saveJMenuItemMousePressed_1 this l_evt)))))) (JR.superInit "MouseAdapter" 0 janon ) janon))
        (jm_add_1 (JR.lexicalField this 'f_fileJMenu) (JR.lexicalField this 'f_saveJMenuItem))
        (jm_setText_1 (JR.lexicalField this 'f_saveAsJMenuItem) "SaveAs")
        (jm_add_1 (JR.lexicalField this 'f_fileJMenu) (JR.lexicalField this 'f_saveAsJMenuItem))
        (jm_setText_1 (JR.lexicalField this 'f_exportJMenuItem1) "Export")
        (jm_addActionListener_1 (JR.lexicalField this 'f_exportJMenuItem1) (let ((janon (make-instance 'JAnonymous_org_allbinary_graphics_j2me_MyFrame_13))) (setf (slot-value janon 'jcallbacks) (vector (lambda (janonSelf l_evt) 
  (let ()
    (cl-block jreturn
                (jm_exportJMenuItem1ActionPerformed_1 this l_evt)))))) (JR.superInit "ActionListener" 0 janon ) janon))
        (jm_add_1 (JR.lexicalField this 'f_fileJMenu) (JR.lexicalField this 'f_exportJMenuItem1))
        (jm_setText_1 (JR.lexicalField this 'f_exitJMenuItem) "Exit")
        (jm_addActionListener_1 (JR.lexicalField this 'f_exitJMenuItem) (let ((janon (make-instance 'JAnonymous_org_allbinary_graphics_j2me_MyFrame_14))) (setf (slot-value janon 'jcallbacks) (vector (lambda (janonSelf l_evt) 
  (let ()
    (cl-block jreturn
                (jm_exitJMenuItemActionPerformed_1 this l_evt)))))) (JR.superInit "ActionListener" 0 janon ) janon))
        (jm_add_1 (JR.lexicalField this 'f_fileJMenu) (JR.lexicalField this 'f_exitJMenuItem))
        (jm_add_1 (JR.lexicalField this 'f_menuJMenuBar) (JR.lexicalField this 'f_fileJMenu))
        (jm_setText_1 (JR.lexicalField this 'f_viewJMenu) "View")
        (jm_setText_1 (JR.lexicalField this 'f_zoomInJMenuItem) "Zoom In")
        (jm_addMouseListener_1 (JR.lexicalField this 'f_zoomInJMenuItem) (let ((janon (make-instance 'JAnonymous_org_allbinary_graphics_j2me_MyFrame_15))) (setf (slot-value janon 'jcallbacks) (vector (lambda (janonSelf l_evt) 
  (let ()
    (cl-block jreturn
                (jm_zoomInJMenuItemMousePressed_1 this l_evt)))))) (JR.superInit "MouseAdapter" 0 janon ) janon))
        (jm_add_1 (JR.lexicalField this 'f_viewJMenu) (JR.lexicalField this 'f_zoomInJMenuItem))
        (jm_setText_1 (JR.lexicalField this 'f_zoomOutJMenuItem) "Zoom Out")
        (jm_addMouseListener_1 (JR.lexicalField this 'f_zoomOutJMenuItem) (let ((janon (make-instance 'JAnonymous_org_allbinary_graphics_j2me_MyFrame_16))) (setf (slot-value janon 'jcallbacks) (vector (lambda (janonSelf l_evt) 
  (let ()
    (cl-block jreturn
                (jm_zoomOutJMenuItemMousePressed_1 this l_evt)))))) (JR.superInit "MouseAdapter" 0 janon ) janon))
        (jm_add_1 (JR.lexicalField this 'f_viewJMenu) (JR.lexicalField this 'f_zoomOutJMenuItem))
        (jm_add_1 (JR.lexicalField this 'f_menuJMenuBar) (JR.lexicalField this 'f_viewJMenu))
        (jm_setText_1 (JR.lexicalField this 'f_objectJMenu) "Objects")
        (jm_setText_1 (JR.lexicalField this 'f_explodeAllJMenuItem) "Explode All")
        (jm_addMouseListener_1 (JR.lexicalField this 'f_explodeAllJMenuItem) (let ((janon (make-instance 'JAnonymous_org_allbinary_graphics_j2me_MyFrame_17))) (setf (slot-value janon 'jcallbacks) (vector (lambda (janonSelf l_evt) 
  (let ()
    (cl-block jreturn
                (jm_explodeAllJMenuItemMousePressed_1 this l_evt)))))) (JR.superInit "MouseAdapter" 0 janon ) janon))
        (jm_add_1 (JR.lexicalField this 'f_objectJMenu) (JR.lexicalField this 'f_explodeAllJMenuItem))
        (jm_add_1 (JR.lexicalField this 'f_menuJMenuBar) (JR.lexicalField this 'f_objectJMenu))
        (jm_setText_1 (JR.lexicalField this 'f_frameJMenu) "Frame")
        (jm_addActionListener_1 (JR.lexicalField this 'f_frameJMenu) (let ((janon (make-instance 'JAnonymous_org_allbinary_graphics_j2me_MyFrame_18))) (setf (slot-value janon 'jcallbacks) (vector (lambda (janonSelf l_evt) 
  (let ()
    (cl-block jreturn
                (jm_frameJMenuActionPerformed_1 this l_evt)))))) (JR.superInit "ActionListener" 0 janon ) janon))
        (jm_setText_1 (JR.lexicalField this 'f_previousFrameJMenuItem) "Previous")
        (jm_add_1 (JR.lexicalField this 'f_frameJMenu) (JR.lexicalField this 'f_previousFrameJMenuItem))
        (jm_setText_1 (JR.lexicalField this 'f_nextFrameJMenuItem) (slot-value (CommonLabels.jm_getInstance_0) 'f_NEXT))
        (jm_add_1 (JR.lexicalField this 'f_frameJMenu) (JR.lexicalField this 'f_nextFrameJMenuItem))
        (jm_setText_1 (JR.lexicalField this 'f_removeJMenuItem) "Remove")
        (jm_add_1 (JR.lexicalField this 'f_frameJMenu) (JR.lexicalField this 'f_removeJMenuItem))
        (jm_setText_1 (JR.lexicalField this 'f_copyJMenuItem1) "Copy")
        (jm_add_1 (JR.lexicalField this 'f_frameJMenu) (JR.lexicalField this 'f_copyJMenuItem1))
        (jm_setText_1 (JR.lexicalField this 'f_insertAfterJMenuItem) "Ins After")
        (jm_add_1 (JR.lexicalField this 'f_frameJMenu) (JR.lexicalField this 'f_insertAfterJMenuItem))
        (jm_setText_1 (JR.lexicalField this 'f_insertBeforeJMenuItem) "Ins Before")
        (jm_add_1 (JR.lexicalField this 'f_frameJMenu) (JR.lexicalField this 'f_insertBeforeJMenuItem))
        (jm_add_1 (JR.lexicalField this 'f_menuJMenuBar) (JR.lexicalField this 'f_frameJMenu))
        (jm_setText_1 (JR.lexicalField this 'f_generateJMenu) "Generate")
        (jm_setText_1 (JR.lexicalField this 'f_centerJMenuItem) "Center")
        (jm_addActionListener_1 (JR.lexicalField this 'f_centerJMenuItem) (let ((janon (make-instance 'JAnonymous_org_allbinary_graphics_j2me_MyFrame_19))) (setf (slot-value janon 'jcallbacks) (vector (lambda (janonSelf l_evt) 
  (let ()
    (cl-block jreturn
                (jm_centerJMenuItemActionPerformed_1 this l_evt)))))) (JR.superInit "ActionListener" 0 janon ) janon))
        (jm_add_1 (JR.lexicalField this 'f_generateJMenu) (JR.lexicalField this 'f_centerJMenuItem))
        (jm_setText_1 (JR.lexicalField this 'f_autoDamageJMenuItem) "Damage")
        (jm_add_1 (JR.lexicalField this 'f_generateJMenu) (JR.lexicalField this 'f_autoDamageJMenuItem))
        (jm_setText_1 (JR.lexicalField this 'f_autoExplodeJMenuItem) "Explode")
        (jm_addMouseListener_1 (JR.lexicalField this 'f_autoExplodeJMenuItem) (let ((janon (make-instance 'JAnonymous_org_allbinary_graphics_j2me_MyFrame_20))) (setf (slot-value janon 'jcallbacks) (vector (lambda (janonSelf l_evt) 
  (let ()
    (cl-block jreturn
                (jm_autoExplodeJMenuItemMousePressed_1 this l_evt)))))) (JR.superInit "MouseAdapter" 0 janon ) janon))
        (jm_add_1 (JR.lexicalField this 'f_generateJMenu) (JR.lexicalField this 'f_autoExplodeJMenuItem))
        (jm_setText_1 (JR.lexicalField this 'f_autoGrowJMenuItem) "Grow")
        (jm_add_1 (JR.lexicalField this 'f_generateJMenu) (JR.lexicalField this 'f_autoGrowJMenuItem))
        (jm_setText_1 (JR.lexicalField this 'f_jMenuItem1) "Mirror")
        (jm_addActionListener_1 (JR.lexicalField this 'f_jMenuItem1) (let ((janon (make-instance 'JAnonymous_org_allbinary_graphics_j2me_MyFrame_21))) (setf (slot-value janon 'jcallbacks) (vector (lambda (janonSelf l_evt) 
  (let ()
    (cl-block jreturn
                (jm_jMenuItem1ActionPerformed_1 this l_evt)))))) (JR.superInit "ActionListener" 0 janon ) janon))
        (jm_add_1 (JR.lexicalField this 'f_generateJMenu) (JR.lexicalField this 'f_jMenuItem1))
        (jm_setText_1 (JR.lexicalField this 'f_autoRotateGenerationJMenuItem) "Rotate")
        (jm_addMouseListener_1 (JR.lexicalField this 'f_autoRotateGenerationJMenuItem) (let ((janon (make-instance 'JAnonymous_org_allbinary_graphics_j2me_MyFrame_22))) (setf (slot-value janon 'jcallbacks) (vector (lambda (janonSelf l_evt) 
  (let ()
    (cl-block jreturn
                (jm_autoRotateGenerationJMenuItemMousePressed_1 this l_evt)))))) (JR.superInit "MouseAdapter" 0 janon ) janon))
        (jm_add_1 (JR.lexicalField this 'f_generateJMenu) (JR.lexicalField this 'f_autoRotateGenerationJMenuItem))
        (jm_setText_1 (JR.lexicalField this 'f_autoSheildMenuItem) "Shield")
        (jm_add_1 (JR.lexicalField this 'f_generateJMenu) (JR.lexicalField this 'f_autoSheildMenuItem))
        (jm_setText_1 (JR.lexicalField this 'f_autoShrinkJMenuItem) "Shrink")
        (jm_add_1 (JR.lexicalField this 'f_generateJMenu) (JR.lexicalField this 'f_autoShrinkJMenuItem))
        (jm_add_1 (JR.lexicalField this 'f_menuJMenuBar) (JR.lexicalField this 'f_generateJMenu))
        (jm_setText_1 (JR.lexicalField this 'f_jMenu1) "Help")
        (jm_add_1 (JR.lexicalField this 'f_menuJMenuBar) (JR.lexicalField this 'f_jMenu1))
        (jm_setJMenuBar_1 this (JR.lexicalField this 'f_menuJMenuBar))
        (jm_pack_0 this))))

    
(unless (fboundp 'jm_explodeAllJMenuItemMousePressed_1) (cl-defgeneric jm_explodeAllJMenuItemMousePressed_1 (this p1)))
(cl-defmethod jm_explodeAllJMenuItemMousePressed_1 ((this MyFrame) l_evt)
  (let ()
    (cl-block jreturn
        (condition-case jcaught (progn
            (MyCanvasEventService.jm_fire_1 (MyCanvasEvent.jnew_1 (MyCanvasEventSource.jnew_2 (MyCanvasEventService.jstatic_EXPLODE) nil)))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "explodeAllJMenuItemMousePressed" l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_autoExplodeJMenuItemMousePressed_1) (cl-defgeneric jm_autoExplodeJMenuItemMousePressed_1 (this p1)))
(cl-defmethod jm_autoExplodeJMenuItemMousePressed_1 ((this MyFrame) l_evt)
  (let ()
    (cl-block jreturn
        (condition-case jcaught (progn
            (MyCanvasEventService.jm_fire_1 (MyCanvasEvent.jnew_1 (MyCanvasEventSource.jnew_2 (MyCanvasEventService.jstatic_AUTOEXPLODE) nil)))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "autoExplodeJMenuItemMousePressed" l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_stopJjButtonMousePressed_1) (cl-defgeneric jm_stopJjButtonMousePressed_1 (this p1)))
(cl-defmethod jm_stopJjButtonMousePressed_1 ((this MyFrame) l_evt)
  (let ()
    (cl-block jreturn
        (jm_stop_0 (jm_getSelectedWorkArea_0 this)))))

    
(unless (fboundp 'jm_playJButtonMousePressed_1) (cl-defgeneric jm_playJButtonMousePressed_1 (this p1)))
(cl-defmethod jm_playJButtonMousePressed_1 ((this MyFrame) l_evt)
  (let ()
    (cl-block jreturn
        (jm_play_0 (jm_getSelectedWorkArea_0 this)))))

    
(unless (fboundp 'jm_autoRotateGenerationJMenuItemMousePressed_1) (cl-defgeneric jm_autoRotateGenerationJMenuItemMousePressed_1 (this p1)))
(cl-defmethod jm_autoRotateGenerationJMenuItemMousePressed_1 ((this MyFrame) l_evt)
  (let ()
    (cl-block jreturn
        (jm_setVisible_1 (JR.lexicalField this 'f_rotateJDialog) t))))

    
(unless (fboundp 'jm_zoomOutJMenuItemMousePressed_1) (cl-defgeneric jm_zoomOutJMenuItemMousePressed_1 (this p1)))
(cl-defmethod jm_zoomOutJMenuItemMousePressed_1 ((this MyFrame) l_evt)
  (let ()
    (cl-block jreturn
        (jm_changeZoom_1 (jm_getSelectedWorkArea_0 this) (JR.i32 (- 1))))))

    
(unless (fboundp 'jm_zoomInJMenuItemMousePressed_1) (cl-defgeneric jm_zoomInJMenuItemMousePressed_1 (this p1)))
(cl-defmethod jm_zoomInJMenuItemMousePressed_1 ((this MyFrame) l_evt)
  (let ()
    (cl-block jreturn
        (jm_changeZoom_1 (jm_getSelectedWorkArea_0 this) 1))))

    
(unless (fboundp 'jm_openJMenuItemActionPerformed_1) (cl-defgeneric jm_openJMenuItemActionPerformed_1 (this p1)))
(cl-defmethod jm_openJMenuItemActionPerformed_1 ((this MyFrame) l_evt)
  (let ()
    (cl-block jreturn
        (jm_openGraphics_0 this))))

    
(unless (fboundp 'jm_exportJMenuItem1ActionPerformed_1) (cl-defgeneric jm_exportJMenuItem1ActionPerformed_1 (this p1)))
(cl-defmethod jm_exportJMenuItem1ActionPerformed_1 ((this MyFrame) l_evt)
  (let ()
    (cl-block jreturn
        (jm_export_0 this))))

    
(unless (fboundp 'jm_saveJMenuItemMousePressed_1) (cl-defgeneric jm_saveJMenuItemMousePressed_1 (this p1)))
(cl-defmethod jm_saveJMenuItemMousePressed_1 ((this MyFrame) l_evt)
  (let ()
    (cl-block jreturn
        (jm_save_0 this))))

    
(unless (fboundp 'jm_jTabbedPaneStateChanged_1) (cl-defgeneric jm_jTabbedPaneStateChanged_1 (this p1)))
(cl-defmethod jm_jTabbedPaneStateChanged_1 ((this MyFrame) l_evt)
  (let ()
    (cl-block jreturn
        (jm_updateSelectedWorkArea_0 this))))

    
(unless (fboundp 'jm_frameJMenuActionPerformed_1) (cl-defgeneric jm_frameJMenuActionPerformed_1 (this p1)))
(cl-defmethod jm_frameJMenuActionPerformed_1 ((this MyFrame) l_evt)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_exitJMenuItemActionPerformed_1) (cl-defgeneric jm_exitJMenuItemActionPerformed_1 (this p1)))
(cl-defmethod jm_exitJMenuItemActionPerformed_1 ((this MyFrame) l_evt)
  (let ()
    (cl-block jreturn
        (System.jm_exit_1 0))))

    
(unless (fboundp 'jm_newJMenuItemActionPerformed_1) (cl-defgeneric jm_newJMenuItemActionPerformed_1 (this p1)))
(cl-defmethod jm_newJMenuItemActionPerformed_1 ((this MyFrame) l_evt)
  (let ()
    (cl-block jreturn
        (jm_newGraphics_0 this))))

    
(unless (fboundp 'jm_fileJMenuActionPerformed_1) (cl-defgeneric jm_fileJMenuActionPerformed_1 (this p1)))
(cl-defmethod jm_fileJMenuActionPerformed_1 ((this MyFrame) l_evt)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_exitForm_1) (cl-defgeneric jm_exitForm_1 (this p1)))
(cl-defmethod jm_exitForm_1 ((this MyFrame) l_evt)
  (let ()
    (cl-block jreturn
        (System.jm_exit_1 0))))

    
(unless (fboundp 'jm_openJButtonActionPerformed_1) (cl-defgeneric jm_openJButtonActionPerformed_1 (this p1)))
(cl-defmethod jm_openJButtonActionPerformed_1 ((this MyFrame) l_evt)
  (let ()
    (cl-block jreturn
        (jm_openGraphics_0 this))))

    
(unless (fboundp 'jm_jButton2ActionPerformed_1) (cl-defgeneric jm_jButton2ActionPerformed_1 (this p1)))
(cl-defmethod jm_jButton2ActionPerformed_1 ((this MyFrame) l_evt)
  (let ()
    (cl-block jreturn
        (jm_newGraphics_0 this))))

    
(unless (fboundp 'jm_centerJMenuItemActionPerformed_1) (cl-defgeneric jm_centerJMenuItemActionPerformed_1 (this p1)))
(cl-defmethod jm_centerJMenuItemActionPerformed_1 ((this MyFrame) l_evt)
  (let ()
    (cl-block jreturn
        (condition-case jcaught (progn
            (MyCanvasEventService.jm_fire_1 (MyCanvasEvent.jnew_1 (MyCanvasEventSource.jnew_2 (MyCanvasEventService.jstatic_CENTER) nil)))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "centerJMenuItemActionPerformed" l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_saveJButtonActionPerformed_1) (cl-defgeneric jm_saveJButtonActionPerformed_1 (this p1)))
(cl-defmethod jm_saveJButtonActionPerformed_1 ((this MyFrame) l_evt)
  (let ()
    (cl-block jreturn
        (jm_save_0 this))))

    
(unless (fboundp 'jm_jButton1ActionPerformed_1) (cl-defgeneric jm_jButton1ActionPerformed_1 (this p1)))
(cl-defmethod jm_jButton1ActionPerformed_1 ((this MyFrame) l_evt)
  (let ()
    (cl-block jreturn
        (jm_export_0 this))))

    
(unless (fboundp 'jm_jMenuItem1ActionPerformed_1) (cl-defgeneric jm_jMenuItem1ActionPerformed_1 (this p1)))
(cl-defmethod jm_jMenuItem1ActionPerformed_1 ((this MyFrame) l_evt)
  (let ()
    (cl-block jreturn
        (condition-case jcaught (progn
            (jm_autoMirror_0 (jm_getSelectedWorkArea_0 this))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "centerJMenuItemActionPerformed" l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_onFiles_1) (cl-defgeneric jm_onFiles_1 (this p1)))
(cl-defmethod jm_onFiles_1 ((this MyFrame) l_files)
  (let (l_document l_workAreaJPanel l_index)
    (cl-block jreturn
        (condition-case jcaught (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat "Reading: " (JR.str l_files)) this "onFiles")
            (progn
                (setf l_index 0)
                (cl-block jbreak (while (< l_index (length l_files))
                    (cl-block jcontinue
                (setf l_document (jm_createDocument_1 (DomHelper.jm_getInstance_0) (aref l_files l_index)))
                (setf l_workAreaJPanel (WorkAreaJPanel.jnew_2 (WorkAreaDom.jnew_1 l_document) (jm_getSize_0 this)))
                (jm_setLayout_1 l_workAreaJPanel (GridLayout.jnew_2 1 1))
                (jm_add_1 this l_workAreaJPanel))
                    (setf l_index (JR.i32 (+ l_index 1))))))
            (jm_setVisible_1 (JR.lexicalField this 'f_fileJDialog) nil)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "onFiles" l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_newGraphics_0) (cl-defgeneric jm_newGraphics_0 (this)))
(cl-defmethod jm_newGraphics_0 ((this MyFrame))
  (let (l_newName l_dim l_newDialog)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_newName (JR.concat "graphic" (JR.str (MyFrame.jstatic_numberOfWorkAreas))))
            (setf l_dim (jm_getSize_0 this))
            (setf l_newDialog (NewWorkAreaJDialog.jnew_4 this nil l_dim l_newName))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (LOGGING.jm_contains_1 (LOGGING.jstatic_MENUEVENT))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_guiLog) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "newJMenuItemActionPerformed" l_e))))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_openGraphics_0) (cl-defgeneric jm_openGraphics_0 (this)))
(cl-defmethod jm_openGraphics_0 ((this MyFrame))
  (let ()
    (cl-block jreturn
        (condition-case jcaught (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) "Starting" this "openImageJMenuItemActionPerformed")
            (jm_setVisible_1 (JR.lexicalField this 'f_fileJDialog) t)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (LOGGING.jm_contains_1 (LOGGING.jstatic_MENUEVENT))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_guiLog) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "open" l_e))))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_export_0) (cl-defgeneric jm_export_0 (this)))
(cl-defmethod jm_export_0 ((this MyFrame))
  (let (l_workAreaJPanel l_file l_document)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_workAreaJPanel (jm_getSelectedComponent_0 (JR.lexicalField this 'f_jTabbedPane)))
            (setf l_file (File.jnew_1 (JR.concat (JR.concat (JR.concat (MyFrame.jstatic_SAVE_PATH) "/") (jm_getName_0 l_workAreaJPanel)) (JR.lexicalField this 'f_JAVAEXTENSION))))
            (setf l_document (jm_toDocument_0 l_workAreaJPanel))
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat "Export: " (jm_toString_1 (DomHelper.jm_getInstance_0) l_document)) this "exportJMenuItem1ActionPerformed")
            (jm_export_3 (JR.lexicalField this 'f_xslHelper) l_file (JR.concat (JR.concat (MyFrame.jstatic_TEMPLATE_EXPORT_PATH) "/") (JR.lexicalField this 'f_JAVA_TEMPLATE)) l_document)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (LOGGING.jm_contains_1 (LOGGING.jstatic_MENUEVENT))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_guiLog) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "export" l_e))))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_save_0) (cl-defgeneric jm_save_0 (this)))
(cl-defmethod jm_save_0 ((this MyFrame))
  (let (l_workAreaJPanel)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_workAreaJPanel (jm_getSelectedComponent_0 (JR.lexicalField this 'f_jTabbedPane)))
            (jm_save_2 (DomHelper.jm_getInstance_0) (File.jnew_1 (JR.concat (JR.concat (JR.concat (MyFrame.jstatic_SAVE_PATH) "/") (jm_getName_0 l_workAreaJPanel)) (JR.lexicalField this 'f_SAVEEXTENSION))) (jm_toDocument_0 l_workAreaJPanel))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (LOGGING.jm_contains_1 (LOGGING.jstatic_MENUEVENT))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_guiLog) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_SAVE) l_e))))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_onHashMap_1) (cl-defgeneric jm_onHashMap_1 (this p1)))
(cl-defmethod jm_onHashMap_1 ((this MyFrame) l_hashMap)
  (let (l_angleIncrementInteger l_totalRotationInteger)
    (cl-block jreturn
        (setf l_angleIncrementInteger (jm_get_1 l_hashMap (JR.str 0)))
        (setf l_totalRotationInteger (jm_get_1 l_hashMap (JR.str 1)))
        (jm_autoRotate_2 (jm_getSelectedWorkArea_0 this) (jm_intValue_0 l_angleIncrementInteger) (jm_intValue_0 l_totalRotationInteger)))))

    
(unless (fboundp 'jm_getSelectedWorkArea_0) (cl-defgeneric jm_getSelectedWorkArea_0 (this)))
(cl-defmethod jm_getSelectedWorkArea_0 ((this MyFrame))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_getSelectedComponent_0 (JR.lexicalField this 'f_jTabbedPane))))))

    
(unless (fboundp 'jm_updateSelectedWorkArea_0) (cl-defgeneric jm_updateSelectedWorkArea_0 (this)))
(cl-defmethod jm_updateSelectedWorkArea_0 ((this MyFrame))
  (let (l_numberOfTabs l_workAreaJPanel l_index)
    (cl-block jreturn
        (setf l_numberOfTabs (jm_getTabCount_0 (JR.lexicalField this 'f_jTabbedPane)))
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index l_numberOfTabs)
                (cl-block jcontinue
            (setf l_workAreaJPanel (jm_getComponentAt_1 (JR.lexicalField this 'f_jTabbedPane) l_index))
            (jm_deselect_0 l_workAreaJPanel))
                (setf l_index (JR.i32 (+ l_index 1))))))
        (setf l_workAreaJPanel (jm_getSelectedComponent_0 (JR.lexicalField this 'f_jTabbedPane)))
        (if (not (null l_workAreaJPanel))
            (progn
            (jm_select_0 l_workAreaJPanel))))))

    
(unless (fboundp 'jm_add_1) (cl-defgeneric jm_add_1 (this p1)))
(cl-defmethod jm_add_1 ((this MyFrame) l_newCanvasInterface)
  (let (l_animationThread)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf (MyFrame.jstatic_numberOfWorkAreas) (JR.i32 (+ (MyFrame.jstatic_numberOfWorkAreas) 1)))
            (if (= (MyFrame.jstatic_numberOfWorkAreas) (MyFrame.jstatic_MAXWORKAREAS))
                (progn
                (JR.throw (JR.newException "Exception"))))
            (jm_addTab_2 (JR.lexicalField this 'f_jTabbedPane) (jm_getName_0 l_newCanvasInterface) l_newCanvasInterface)
            (jm_setSelectedComponent_1 (JR.lexicalField this 'f_jTabbedPane) l_newCanvasInterface)
            (setf l_animationThread (Thread.jnew_1 l_newCanvasInterface))
            (jm_start_0 l_animationThread)
            (jm_updateSelectedWorkArea_0 this)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (LOGGING.jm_contains_1 (LOGGING.jstatic_GRAPHICSCREATION))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_guiLog) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "addNewCanvas" l_e))))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_keyPressed_1) (cl-defgeneric jm_keyPressed_1 (this p1)))
(cl-defmethod jm_keyPressed_1 ((this MyFrame) l_keyEvent)
  (let ()
    (cl-block jreturn
        (jm_keyPressed_1 (jm_getSelectedWorkArea_0 this) l_keyEvent))))

    
(unless (fboundp 'jm_keyReleased_1) (cl-defgeneric jm_keyReleased_1 (this p1)))
(cl-defmethod jm_keyReleased_1 ((this MyFrame) l_keyEvent)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_keyTyped_1) (cl-defgeneric jm_keyTyped_1 (this p1)))
(cl-defmethod jm_keyTyped_1 ((this MyFrame) l_keyEvent)
  (let ()
    (cl-block jreturn nil)))

    
(defun MyFrame.jm_main_1 (l_args)
  (let (l_logUtil)
    (cl-block jreturn
        (condition-case jcaught (progn
            (AngleFactory.jm_getInstance_0)
            (jm_init_0 (SmallIntegerSingletonFactory.jm_getInstance_0))
            (jm_show_0 (MyFrame.jnew_0))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (setf l_logUtil (LogUtil.jm_getInstance_0))
            (jm_put_4 l_logUtil (slot-value (CommonStrings.jm_getInstance_0) 'f_EXCEPTION) nil "main" l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))
(JR.inheritStatics "MyFrame" "JFrame")
(JR.inheritStatics "MyFrame" "FileJDialogListenerInterface")
(JR.inheritStatics "MyFrame" "HashMapJDialogListenerInterface")
(JR.inheritStatics "MyFrame" "KeyListener")


(JR.classPackage "MyFrame" "org.allbinary.graphics.j2me")

(defclass JAnonymous_org_allbinary_graphics_j2me_MyFrame_1 (WindowAdapter) ((jcallbacks :initform [])))
(JR.defmethod jm_windowClosing_1 ((this JAnonymous_org_allbinary_graphics_j2me_MyFrame_1) l_evt) (funcall (aref (slot-value this 'jcallbacks) 0) this l_evt))

(defclass JAnonymous_org_allbinary_graphics_j2me_MyFrame_2 (ActionListener) ((jcallbacks :initform [])))
(JR.defmethod jm_actionPerformed_1 ((this JAnonymous_org_allbinary_graphics_j2me_MyFrame_2) l_evt) (funcall (aref (slot-value this 'jcallbacks) 0) this l_evt))

(defclass JAnonymous_org_allbinary_graphics_j2me_MyFrame_3 (ActionListener) ((jcallbacks :initform [])))
(JR.defmethod jm_actionPerformed_1 ((this JAnonymous_org_allbinary_graphics_j2me_MyFrame_3) l_evt) (funcall (aref (slot-value this 'jcallbacks) 0) this l_evt))

(defclass JAnonymous_org_allbinary_graphics_j2me_MyFrame_4 (ActionListener) ((jcallbacks :initform [])))
(JR.defmethod jm_actionPerformed_1 ((this JAnonymous_org_allbinary_graphics_j2me_MyFrame_4) l_evt) (funcall (aref (slot-value this 'jcallbacks) 0) this l_evt))

(defclass JAnonymous_org_allbinary_graphics_j2me_MyFrame_5 (ActionListener) ((jcallbacks :initform [])))
(JR.defmethod jm_actionPerformed_1 ((this JAnonymous_org_allbinary_graphics_j2me_MyFrame_5) l_evt) (funcall (aref (slot-value this 'jcallbacks) 0) this l_evt))

(defclass JAnonymous_org_allbinary_graphics_j2me_MyFrame_6 (MouseAdapter) ((jcallbacks :initform [])))
(JR.defmethod jm_mousePressed_1 ((this JAnonymous_org_allbinary_graphics_j2me_MyFrame_6) l_evt) (funcall (aref (slot-value this 'jcallbacks) 0) this l_evt))

(defclass JAnonymous_org_allbinary_graphics_j2me_MyFrame_7 (MouseAdapter) ((jcallbacks :initform [])))
(JR.defmethod jm_mousePressed_1 ((this JAnonymous_org_allbinary_graphics_j2me_MyFrame_7) l_evt) (funcall (aref (slot-value this 'jcallbacks) 0) this l_evt))

(defclass JAnonymous_org_allbinary_graphics_j2me_MyFrame_8 (ChangeListener) ((jcallbacks :initform [])))
(JR.defmethod jm_stateChanged_1 ((this JAnonymous_org_allbinary_graphics_j2me_MyFrame_8) l_evt) (funcall (aref (slot-value this 'jcallbacks) 0) this l_evt))

(defclass JAnonymous_org_allbinary_graphics_j2me_MyFrame_9 (ActionListener) ((jcallbacks :initform [])))
(JR.defmethod jm_actionPerformed_1 ((this JAnonymous_org_allbinary_graphics_j2me_MyFrame_9) l_evt) (funcall (aref (slot-value this 'jcallbacks) 0) this l_evt))

(defclass JAnonymous_org_allbinary_graphics_j2me_MyFrame_10 (ActionListener) ((jcallbacks :initform [])))
(JR.defmethod jm_actionPerformed_1 ((this JAnonymous_org_allbinary_graphics_j2me_MyFrame_10) l_evt) (funcall (aref (slot-value this 'jcallbacks) 0) this l_evt))

(defclass JAnonymous_org_allbinary_graphics_j2me_MyFrame_11 (ActionListener) ((jcallbacks :initform [])))
(JR.defmethod jm_actionPerformed_1 ((this JAnonymous_org_allbinary_graphics_j2me_MyFrame_11) l_evt) (funcall (aref (slot-value this 'jcallbacks) 0) this l_evt))

(defclass JAnonymous_org_allbinary_graphics_j2me_MyFrame_12 (MouseAdapter) ((jcallbacks :initform [])))
(JR.defmethod jm_mousePressed_1 ((this JAnonymous_org_allbinary_graphics_j2me_MyFrame_12) l_evt) (funcall (aref (slot-value this 'jcallbacks) 0) this l_evt))

(defclass JAnonymous_org_allbinary_graphics_j2me_MyFrame_13 (ActionListener) ((jcallbacks :initform [])))
(JR.defmethod jm_actionPerformed_1 ((this JAnonymous_org_allbinary_graphics_j2me_MyFrame_13) l_evt) (funcall (aref (slot-value this 'jcallbacks) 0) this l_evt))

(defclass JAnonymous_org_allbinary_graphics_j2me_MyFrame_14 (ActionListener) ((jcallbacks :initform [])))
(JR.defmethod jm_actionPerformed_1 ((this JAnonymous_org_allbinary_graphics_j2me_MyFrame_14) l_evt) (funcall (aref (slot-value this 'jcallbacks) 0) this l_evt))

(defclass JAnonymous_org_allbinary_graphics_j2me_MyFrame_15 (MouseAdapter) ((jcallbacks :initform [])))
(JR.defmethod jm_mousePressed_1 ((this JAnonymous_org_allbinary_graphics_j2me_MyFrame_15) l_evt) (funcall (aref (slot-value this 'jcallbacks) 0) this l_evt))

(defclass JAnonymous_org_allbinary_graphics_j2me_MyFrame_16 (MouseAdapter) ((jcallbacks :initform [])))
(JR.defmethod jm_mousePressed_1 ((this JAnonymous_org_allbinary_graphics_j2me_MyFrame_16) l_evt) (funcall (aref (slot-value this 'jcallbacks) 0) this l_evt))

(defclass JAnonymous_org_allbinary_graphics_j2me_MyFrame_17 (MouseAdapter) ((jcallbacks :initform [])))
(JR.defmethod jm_mousePressed_1 ((this JAnonymous_org_allbinary_graphics_j2me_MyFrame_17) l_evt) (funcall (aref (slot-value this 'jcallbacks) 0) this l_evt))

(defclass JAnonymous_org_allbinary_graphics_j2me_MyFrame_18 (ActionListener) ((jcallbacks :initform [])))
(JR.defmethod jm_actionPerformed_1 ((this JAnonymous_org_allbinary_graphics_j2me_MyFrame_18) l_evt) (funcall (aref (slot-value this 'jcallbacks) 0) this l_evt))

(defclass JAnonymous_org_allbinary_graphics_j2me_MyFrame_19 (ActionListener) ((jcallbacks :initform [])))
(JR.defmethod jm_actionPerformed_1 ((this JAnonymous_org_allbinary_graphics_j2me_MyFrame_19) l_evt) (funcall (aref (slot-value this 'jcallbacks) 0) this l_evt))

(defclass JAnonymous_org_allbinary_graphics_j2me_MyFrame_20 (MouseAdapter) ((jcallbacks :initform [])))
(JR.defmethod jm_mousePressed_1 ((this JAnonymous_org_allbinary_graphics_j2me_MyFrame_20) l_evt) (funcall (aref (slot-value this 'jcallbacks) 0) this l_evt))

(defclass JAnonymous_org_allbinary_graphics_j2me_MyFrame_21 (ActionListener) ((jcallbacks :initform [])))
(JR.defmethod jm_actionPerformed_1 ((this JAnonymous_org_allbinary_graphics_j2me_MyFrame_21) l_evt) (funcall (aref (slot-value this 'jcallbacks) 0) this l_evt))

(defclass JAnonymous_org_allbinary_graphics_j2me_MyFrame_22 (MouseAdapter) ((jcallbacks :initform [])))
(JR.defmethod jm_mousePressed_1 ((this JAnonymous_org_allbinary_graphics_j2me_MyFrame_22) l_evt) (funcall (aref (slot-value this 'jcallbacks) 0) this l_evt))

