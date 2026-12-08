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
;;;; package org.allbinary.image.gui

(defclass ImageToolJFrame (JFrame)
  ((f_logUtil :initform nil)
   (f_commonStrings :initform nil)
   (f_fileJDialog :initform nil)
   (f_imageProcessorInput :initform nil)
   (f_analysisActionJDialog :initform nil)
   (f_analyzeJMenuItem :initform nil)
   (f_blueJLabel :initform nil)
   (f_colorRangeJLabel :initform nil)
   (f_createStripImageJMenuItem :initform nil)
   (f_fileJMenu :initform nil)
   (f_generateSpriteSplitterMenuItem :initform nil)
   (f_generateRotationMenuItem :initform nil)
   (f_generateMirrorSpriteMenuItem :initform nil)
   (f_generateRotationSpriteJMenuItem :initform nil)
   (f_greenJLabel :initform nil)
   (f_jPanel1 :initform nil)
   (f_mainJMenuBar :initform nil)
   (f_maxBlueJTextField :initform nil)
   (f_maxGreenJTextField :initform nil)
   (f_maxJLabel :initform nil)
   (f_maxRedJTextField :initform nil)
   (f_minBlueJTextField :initform nil)
   (f_minGreenJTextField :initform nil)
   (f_minJLabel :initform nil)
   (f_minRedJTextField :initform nil)
   (f_mirrorJMenuItem :initform nil)
   (f_okJButton :initform nil)
   (f_openImageJMenuItem :initform nil)
   (f_processingJMenu :initform nil)
   (f_redJLabel :initform nil)
   (f_scaleImagesJMenuItem :initform nil)
   (f_canvasImagesJMenuItem :initform nil)
   (f_createIconImagesJMenuItem :initform nil)
   (f_titleJLabel :initform nil)))

(JR.registerInterfaces (quote ImageToolJFrame) (quote (FileJDialogListenerInterface )))

(defvar ImageToolJFrame.jcell_imageProcessorInputCompositeInterface :jnone)
(defun ImageToolJFrame.jstatic_imageProcessorInputCompositeInterface ()
  (when (eq ImageToolJFrame.jcell_imageProcessorInputCompositeInterface :jnone) (setq ImageToolJFrame.jcell_imageProcessorInputCompositeInterface nil) (setq ImageToolJFrame.jcell_imageProcessorInputCompositeInterface nil))
  ImageToolJFrame.jcell_imageProcessorInputCompositeInterface)
(defun ImageToolJFrame.jset_imageProcessorInputCompositeInterface (value) (setq ImageToolJFrame.jcell_imageProcessorInputCompositeInterface value))
(gv-define-simple-setter ImageToolJFrame.jstatic_imageProcessorInputCompositeInterface ImageToolJFrame.jset_imageProcessorInputCompositeInterface)

    
(defun ImageToolJFrame.jnew_0 ()
  (let ((this (make-instance 'ImageToolJFrame)))
    (ImageToolJFrame.jinit_0 this)
    this))

(defun ImageToolJFrame.jinit_0 (this)
  (JR.superInit "JFrame" 0 this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_commonStrings) (CommonStrings.jm_getInstance_0))
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
  (let (l_commonPhoneStrings)
    (cl-block jreturn
        (jm_initComponents_0 this)
        (setf l_commonPhoneStrings (CommonPhoneStrings.jm_getInstance_0))
        (jm_setSize_2 this 640 480)
        (jm_setText_1 (jm_getMaxRedJTextField_0 this) "255")
        (jm_setText_1 (jm_getMaxGreenJTextField_0 this) "255")
        (jm_setText_1 (jm_getMaxBlueJTextField_0 this) "255")
        (jm_setText_1 (jm_getMinRedJTextField_0 this) (slot-value l_commonPhoneStrings 'f_ZERO))
        (jm_setText_1 (jm_getMinGreenJTextField_0 this) (slot-value l_commonPhoneStrings 'f_ZERO))
        (jm_setText_1 (jm_getMinBlueJTextField_0 this) (slot-value l_commonPhoneStrings 'f_ZERO))
        (setf (JR.lexicalField this 'f_fileJDialog) (FileJDialog.jnew_0))
        (jm_addFinishedListener_1 (JR.lexicalField this 'f_fileJDialog) this)))
  this)

    
(unless (fboundp 'jm_initComponents_0) (cl-defgeneric jm_initComponents_0 (this)))
(cl-defmethod jm_initComponents_0 ((this ImageToolJFrame))
  (let (l_analysisActionJDialogLayout)
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_analysisActionJDialog) (JDialog.jnew_0))
        (setf (JR.lexicalField this 'f_titleJLabel) (JLabel.jnew_0))
        (setf (JR.lexicalField this 'f_colorRangeJLabel) (JLabel.jnew_0))
        (setf (JR.lexicalField this 'f_redJLabel) (JLabel.jnew_0))
        (setf (JR.lexicalField this 'f_minJLabel) (JLabel.jnew_0))
        (setf (JR.lexicalField this 'f_maxJLabel) (JLabel.jnew_0))
        (setf (JR.lexicalField this 'f_greenJLabel) (JLabel.jnew_0))
        (setf (JR.lexicalField this 'f_blueJLabel) (JLabel.jnew_0))
        (setf (JR.lexicalField this 'f_minRedJTextField) (JTextField.jnew_0))
        (setf (JR.lexicalField this 'f_maxRedJTextField) (JTextField.jnew_0))
        (setf (JR.lexicalField this 'f_maxGreenJTextField) (JTextField.jnew_0))
        (setf (JR.lexicalField this 'f_minBlueJTextField) (JTextField.jnew_0))
        (setf (JR.lexicalField this 'f_maxBlueJTextField) (JTextField.jnew_0))
        (setf (JR.lexicalField this 'f_okJButton) (JButton.jnew_0))
        (setf (JR.lexicalField this 'f_minGreenJTextField) (JTextField.jnew_0))
        (setf (JR.lexicalField this 'f_jPanel1) (JPanel.jnew_0))
        (setf (JR.lexicalField this 'f_mainJMenuBar) (JMenuBar.jnew_0))
        (setf (JR.lexicalField this 'f_fileJMenu) (JMenu.jnew_0))
        (setf (JR.lexicalField this 'f_openImageJMenuItem) (JMenuItem.jnew_0))
        (setf (JR.lexicalField this 'f_processingJMenu) (JMenu.jnew_0))
        (setf (JR.lexicalField this 'f_analyzeJMenuItem) (JMenuItem.jnew_0))
        (setf (JR.lexicalField this 'f_generateSpriteSplitterMenuItem) (JMenuItem.jnew_0))
        (setf (JR.lexicalField this 'f_generateRotationMenuItem) (JMenuItem.jnew_0))
        (setf (JR.lexicalField this 'f_generateMirrorSpriteMenuItem) (JMenuItem.jnew_0))
        (setf (JR.lexicalField this 'f_generateRotationSpriteJMenuItem) (JMenuItem.jnew_0))
        (setf (JR.lexicalField this 'f_createStripImageJMenuItem) (JMenuItem.jnew_0))
        (setf (JR.lexicalField this 'f_mirrorJMenuItem) (JMenuItem.jnew_0))
        (setf (JR.lexicalField this 'f_scaleImagesJMenuItem) (JMenuItem.jnew_0))
        (setf (JR.lexicalField this 'f_canvasImagesJMenuItem) (JMenuItem.jnew_0))
        (setf (JR.lexicalField this 'f_createIconImagesJMenuItem) (JMenuItem.jnew_0))
        (jm_setMinimumSize_1 (JR.lexicalField this 'f_analysisActionJDialog) (Dimension.jnew_2 350 250))
        (jm_setText_1 (JR.lexicalField this 'f_titleJLabel) "              Color At Action Options            ")
        (jm_setText_1 (JR.lexicalField this 'f_colorRangeJLabel) "Color Range")
        (jm_setText_1 (JR.lexicalField this 'f_redJLabel) "Red:")
        (jm_setText_1 (JR.lexicalField this 'f_minJLabel) "Minimum")
        (jm_setText_1 (JR.lexicalField this 'f_maxJLabel) "Maximum")
        (jm_setText_1 (JR.lexicalField this 'f_greenJLabel) "Green:")
        (jm_setText_1 (JR.lexicalField this 'f_blueJLabel) "Blue:")
        (jm_setText_1 (JR.lexicalField this 'f_okJButton) "OK")
        (jm_addActionListener_1 (JR.lexicalField this 'f_okJButton) (let ((janon (make-instance 'JAnonymous_org_allbinary_image_gui_ImageToolJFrame_1))) (setf (slot-value janon 'jcallbacks) (vector (lambda (janonSelf l_evt) 
  (let ()
    (cl-block jreturn
                (jm_okJButtonActionPerformed_1 this l_evt)))))) (JR.superInit "ActionListener" 0 janon ) janon))
        (setf l_analysisActionJDialogLayout (GroupLayout.jnew_1 (jm_getContentPane_0 (JR.lexicalField this 'f_analysisActionJDialog))))
        (jm_setLayout_1 (jm_getContentPane_0 (JR.lexicalField this 'f_analysisActionJDialog)) l_analysisActionJDialogLayout)
        (jm_setHorizontalGroup_1 l_analysisActionJDialogLayout (jm_add_1 (jm_createParallelGroup_1 l_analysisActionJDialogLayout (GroupLayout.jstatic_LEADING)) (jm_add_1 (jm_addContainerGap_0 (jm_createSequentialGroup_0 l_analysisActionJDialogLayout)) (jm_add_2 (jm_add_1 (jm_createParallelGroup_1 l_analysisActionJDialogLayout (GroupLayout.jstatic_LEADING)) (jm_addContainerGap_0 (jm_add_1 (jm_addPreferredGap_1 (jm_add_1 (jm_add_3 (jm_add_1 (jm_createSequentialGroup_0 l_analysisActionJDialogLayout) (jm_add_1 (jm_add_1 (jm_add_1 (jm_add_1 (jm_createParallelGroup_1 l_analysisActionJDialogLayout (GroupLayout.jstatic_LEADING)) (JR.lexicalField this 'f_blueJLabel)) (JR.lexicalField this 'f_greenJLabel)) (JR.lexicalField this 'f_redJLabel)) (JR.lexicalField this 'f_colorRangeJLabel))) 29 29 29) (jm_add_1 (jm_add_5 (jm_createParallelGroup_1 l_analysisActionJDialogLayout (GroupLayout.jstatic_LEADING)) (GroupLayout.jstatic_TRAILING) (JR.lexicalField this 'f_minJLabel) (GroupLayout.jstatic_DEFAULT_SIZE) 58 (Short.jstatic_MAX_VALUE)) (jm_add_2 (jm_add_5 (jm_add_2 (jm_add_2 (jm_createParallelGroup_2 l_analysisActionJDialogLayout (GroupLayout.jstatic_TRAILING) nil) (GroupLayout.jstatic_LEADING) (JR.lexicalField this 'f_minBlueJTextField)) (GroupLayout.jstatic_LEADING) (JR.lexicalField this 'f_minGreenJTextField)) (GroupLayout.jstatic_LEADING) (JR.lexicalField this 'f_minRedJTextField) (GroupLayout.jstatic_DEFAULT_SIZE) 42 (Short.jstatic_MAX_VALUE)) (GroupLayout.jstatic_LEADING) (JR.lexicalField this 'f_okJButton)))) (LayoutStyle.jstatic_RELATED)) (jm_add_5 (jm_add_2 (jm_createParallelGroup_1 l_analysisActionJDialogLayout (GroupLayout.jstatic_TRAILING)) (GroupLayout.jstatic_LEADING) (jm_addPreferredGap_3 (jm_add_1 (jm_createSequentialGroup_0 l_analysisActionJDialogLayout) (jm_add_2 (jm_add_2 (jm_createParallelGroup_2 l_analysisActionJDialogLayout (GroupLayout.jstatic_TRAILING) nil) (GroupLayout.jstatic_LEADING) (JR.lexicalField this 'f_maxRedJTextField)) (GroupLayout.jstatic_LEADING) (jm_add_1 (jm_add_3 (jm_createSequentialGroup_0 l_analysisActionJDialogLayout) 1 1 1) (jm_add_4 (jm_add_1 (jm_createParallelGroup_1 l_analysisActionJDialogLayout (GroupLayout.jstatic_LEADING)) (JR.lexicalField this 'f_maxBlueJTextField)) (JR.lexicalField this 'f_maxGreenJTextField) (GroupLayout.jstatic_PREFERRED_SIZE) 43 (GroupLayout.jstatic_PREFERRED_SIZE))))) (LayoutStyle.jstatic_RELATED) 17 (Short.jstatic_MAX_VALUE))) (GroupLayout.jstatic_LEADING) (JR.lexicalField this 'f_maxJLabel) (GroupLayout.jstatic_DEFAULT_SIZE) 61 (Short.jstatic_MAX_VALUE))))) (GroupLayout.jstatic_TRAILING) (jm_add_3 (jm_add_1 (jm_createSequentialGroup_0 l_analysisActionJDialogLayout) (JR.lexicalField this 'f_titleJLabel)) 25 25 25)))))
        (jm_setVerticalGroup_1 l_analysisActionJDialogLayout (jm_add_1 (jm_createParallelGroup_1 l_analysisActionJDialogLayout (GroupLayout.jstatic_LEADING)) (jm_addContainerGap_2 (jm_add_1 (jm_add_3 (jm_add_1 (jm_addPreferredGap_1 (jm_add_1 (jm_addPreferredGap_1 (jm_add_1 (jm_addPreferredGap_1 (jm_add_1 (jm_addPreferredGap_1 (jm_add_1 (jm_createSequentialGroup_0 l_analysisActionJDialogLayout) (JR.lexicalField this 'f_titleJLabel)) (LayoutStyle.jstatic_RELATED)) (jm_add_1 (jm_add_1 (jm_add_1 (jm_createParallelGroup_1 l_analysisActionJDialogLayout (GroupLayout.jstatic_BASELINE)) (JR.lexicalField this 'f_minJLabel)) (JR.lexicalField this 'f_colorRangeJLabel)) (JR.lexicalField this 'f_maxJLabel))) (LayoutStyle.jstatic_RELATED)) (jm_add_1 (jm_add_1 (jm_createParallelGroup_1 l_analysisActionJDialogLayout (GroupLayout.jstatic_TRAILING)) (JR.lexicalField this 'f_redJLabel)) (jm_add_4 (jm_add_4 (jm_createParallelGroup_1 l_analysisActionJDialogLayout (GroupLayout.jstatic_BASELINE)) (JR.lexicalField this 'f_minRedJTextField) (GroupLayout.jstatic_PREFERRED_SIZE) (GroupLayout.jstatic_DEFAULT_SIZE) (GroupLayout.jstatic_PREFERRED_SIZE)) (JR.lexicalField this 'f_maxRedJTextField) (GroupLayout.jstatic_PREFERRED_SIZE) (GroupLayout.jstatic_DEFAULT_SIZE) (GroupLayout.jstatic_PREFERRED_SIZE)))) (LayoutStyle.jstatic_RELATED)) (jm_add_1 (jm_add_1 (jm_createParallelGroup_1 l_analysisActionJDialogLayout (GroupLayout.jstatic_TRAILING)) (JR.lexicalField this 'f_greenJLabel)) (jm_add_4 (jm_add_4 (jm_createParallelGroup_1 l_analysisActionJDialogLayout (GroupLayout.jstatic_BASELINE)) (JR.lexicalField this 'f_minGreenJTextField) (GroupLayout.jstatic_PREFERRED_SIZE) (GroupLayout.jstatic_DEFAULT_SIZE) (GroupLayout.jstatic_PREFERRED_SIZE)) (JR.lexicalField this 'f_maxGreenJTextField) (GroupLayout.jstatic_PREFERRED_SIZE) (GroupLayout.jstatic_DEFAULT_SIZE) (GroupLayout.jstatic_PREFERRED_SIZE)))) (LayoutStyle.jstatic_RELATED)) (jm_add_1 (jm_add_1 (jm_createParallelGroup_1 l_analysisActionJDialogLayout (GroupLayout.jstatic_TRAILING)) (JR.lexicalField this 'f_blueJLabel)) (jm_add_4 (jm_add_4 (jm_createParallelGroup_1 l_analysisActionJDialogLayout (GroupLayout.jstatic_BASELINE)) (JR.lexicalField this 'f_minBlueJTextField) (GroupLayout.jstatic_PREFERRED_SIZE) (GroupLayout.jstatic_DEFAULT_SIZE) (GroupLayout.jstatic_PREFERRED_SIZE)) (JR.lexicalField this 'f_maxBlueJTextField) (GroupLayout.jstatic_PREFERRED_SIZE) (GroupLayout.jstatic_DEFAULT_SIZE) (GroupLayout.jstatic_PREFERRED_SIZE)))) 16 16 16) (JR.lexicalField this 'f_okJButton)) (GroupLayout.jstatic_DEFAULT_SIZE) (Short.jstatic_MAX_VALUE))))
        (jm_setDefaultCloseOperation_1 this (WindowConstants.jstatic_EXIT_ON_CLOSE))
        (jm_setLayout_1 (jm_getContentPane_0 this) (GridLayout.jnew_2 1 0))
        (jm_setLayout_1 (JR.lexicalField this 'f_jPanel1) (GridLayout.jnew_2 1 0))
        (jm_add_1 (jm_getContentPane_0 this) (JR.lexicalField this 'f_jPanel1))
        (jm_setText_1 (JR.lexicalField this 'f_fileJMenu) "File")
        (jm_addActionListener_1 (JR.lexicalField this 'f_fileJMenu) (let ((janon (make-instance 'JAnonymous_org_allbinary_image_gui_ImageToolJFrame_2))) (setf (slot-value janon 'jcallbacks) (vector (lambda (janonSelf l_evt) 
  (let ()
    (cl-block jreturn
                (jm_fileJMenuActionPerformed_1 this l_evt)))))) (JR.superInit "ActionListener" 0 janon ) janon))
        (jm_setText_1 (JR.lexicalField this 'f_openImageJMenuItem) "Open")
        (jm_addActionListener_1 (JR.lexicalField this 'f_openImageJMenuItem) (let ((janon (make-instance 'JAnonymous_org_allbinary_image_gui_ImageToolJFrame_3))) (setf (slot-value janon 'jcallbacks) (vector (lambda (janonSelf l_evt) 
  (let ()
    (cl-block jreturn
                (jm_openImageJMenuItemActionPerformed_1 this l_evt)))))) (JR.superInit "ActionListener" 0 janon ) janon))
        (jm_add_1 (JR.lexicalField this 'f_fileJMenu) (JR.lexicalField this 'f_openImageJMenuItem))
        (jm_add_1 (JR.lexicalField this 'f_mainJMenuBar) (JR.lexicalField this 'f_fileJMenu))
        (jm_setText_1 (JR.lexicalField this 'f_processingJMenu) "Processing")
        (jm_addActionListener_1 (JR.lexicalField this 'f_processingJMenu) (let ((janon (make-instance 'JAnonymous_org_allbinary_image_gui_ImageToolJFrame_4))) (setf (slot-value janon 'jcallbacks) (vector (lambda (janonSelf l_evt) 
  (let ()
    (cl-block jreturn
                (jm_processingJMenuActionPerformed_1 this l_evt)))))) (JR.superInit "ActionListener" 0 janon ) janon))
        (jm_setText_1 (JR.lexicalField this 'f_analyzeJMenuItem) "Image Analyze")
        (jm_addActionListener_1 (JR.lexicalField this 'f_analyzeJMenuItem) (let ((janon (make-instance 'JAnonymous_org_allbinary_image_gui_ImageToolJFrame_5))) (setf (slot-value janon 'jcallbacks) (vector (lambda (janonSelf l_evt) 
  (let ()
    (cl-block jreturn
                (jm_analyzeJMenuItemActionPerformed_1 this l_evt)))))) (JR.superInit "ActionListener" 0 janon ) janon))
        (jm_add_1 (JR.lexicalField this 'f_processingJMenu) (JR.lexicalField this 'f_analyzeJMenuItem))
        (jm_setText_1 (JR.lexicalField this 'f_generateMirrorSpriteMenuItem) "Mirror Sprite Generator")
        (jm_addActionListener_1 (JR.lexicalField this 'f_generateMirrorSpriteMenuItem) (let ((janon (make-instance 'JAnonymous_org_allbinary_image_gui_ImageToolJFrame_6))) (setf (slot-value janon 'jcallbacks) (vector (lambda (janonSelf l_evt) 
  (let ()
    (cl-block jreturn
                (jm_generateMirrorSpriteMenuItemActionPerformed_1 this l_evt)))))) (JR.superInit "ActionListener" 0 janon ) janon))
        (jm_add_1 (JR.lexicalField this 'f_processingJMenu) (JR.lexicalField this 'f_generateMirrorSpriteMenuItem))
        (jm_setText_1 (JR.lexicalField this 'f_generateRotationSpriteJMenuItem) "Rotation Sprite Generator")
        (jm_addActionListener_1 (JR.lexicalField this 'f_generateRotationSpriteJMenuItem) (let ((janon (make-instance 'JAnonymous_org_allbinary_image_gui_ImageToolJFrame_7))) (setf (slot-value janon 'jcallbacks) (vector (lambda (janonSelf l_evt) 
  (let ()
    (cl-block jreturn
                (jm_generateRotationSpriteJMenuItemActionPerformed_1 this l_evt)))))) (JR.superInit "ActionListener" 0 janon ) janon))
        (jm_add_1 (JR.lexicalField this 'f_processingJMenu) (JR.lexicalField this 'f_generateRotationSpriteJMenuItem))
        (jm_setText_1 (JR.lexicalField this 'f_generateSpriteSplitterMenuItem) "Sprite Splitter Generator")
        (jm_addActionListener_1 (JR.lexicalField this 'f_generateSpriteSplitterMenuItem) (let ((janon (make-instance 'JAnonymous_org_allbinary_image_gui_ImageToolJFrame_8))) (setf (slot-value janon 'jcallbacks) (vector (lambda (janonSelf l_evt) 
  (let ()
    (cl-block jreturn
                (jm_generateSpriteSplitterMenuItemActionPerformed_1 this l_evt)))))) (JR.superInit "ActionListener" 0 janon ) janon))
        (jm_add_1 (JR.lexicalField this 'f_processingJMenu) (JR.lexicalField this 'f_generateSpriteSplitterMenuItem))
        (jm_setText_1 (JR.lexicalField this 'f_generateRotationMenuItem) "Rotate Image Generator")
        (jm_addActionListener_1 (JR.lexicalField this 'f_generateRotationMenuItem) (let ((janon (make-instance 'JAnonymous_org_allbinary_image_gui_ImageToolJFrame_9))) (setf (slot-value janon 'jcallbacks) (vector (lambda (janonSelf l_evt) 
  (let ()
    (cl-block jreturn
                (jm_generateRotationMenuItemActionPerformed_1 this l_evt)))))) (JR.superInit "ActionListener" 0 janon ) janon))
        (jm_add_1 (JR.lexicalField this 'f_processingJMenu) (JR.lexicalField this 'f_generateRotationMenuItem))
        (jm_setText_1 (JR.lexicalField this 'f_createStripImageJMenuItem) "Multi Image Unifier")
        (jm_addActionListener_1 (JR.lexicalField this 'f_createStripImageJMenuItem) (let ((janon (make-instance 'JAnonymous_org_allbinary_image_gui_ImageToolJFrame_10))) (setf (slot-value janon 'jcallbacks) (vector (lambda (janonSelf l_evt) 
  (let ()
    (cl-block jreturn
                (jm_createStripImageJMenuItemActionPerformed_1 this l_evt)))))) (JR.superInit "ActionListener" 0 janon ) janon))
        (jm_add_1 (JR.lexicalField this 'f_processingJMenu) (JR.lexicalField this 'f_createStripImageJMenuItem))
        (jm_setText_1 (JR.lexicalField this 'f_mirrorJMenuItem) "Mirror Image(s)")
        (jm_addActionListener_1 (JR.lexicalField this 'f_mirrorJMenuItem) (let ((janon (make-instance 'JAnonymous_org_allbinary_image_gui_ImageToolJFrame_11))) (setf (slot-value janon 'jcallbacks) (vector (lambda (janonSelf l_evt) 
  (let ()
    (cl-block jreturn
                (jm_mirrorJMenuItemActionPerformed_1 this l_evt)))))) (JR.superInit "ActionListener" 0 janon ) janon))
        (jm_add_1 (JR.lexicalField this 'f_processingJMenu) (JR.lexicalField this 'f_mirrorJMenuItem))
        (jm_setText_1 (JR.lexicalField this 'f_scaleImagesJMenuItem) "Scale Image(s)")
        (jm_addActionListener_1 (JR.lexicalField this 'f_scaleImagesJMenuItem) (let ((janon (make-instance 'JAnonymous_org_allbinary_image_gui_ImageToolJFrame_12))) (setf (slot-value janon 'jcallbacks) (vector (lambda (janonSelf l_evt) 
  (let ()
    (cl-block jreturn
                (jm_scaleImagesJMenuItemActionPerformed_1 this l_evt)))))) (JR.superInit "ActionListener" 0 janon ) janon))
        (jm_add_1 (JR.lexicalField this 'f_processingJMenu) (JR.lexicalField this 'f_scaleImagesJMenuItem))
        (jm_setText_1 (JR.lexicalField this 'f_canvasImagesJMenuItem) "Canvas Image(s)")
        (jm_addActionListener_1 (JR.lexicalField this 'f_canvasImagesJMenuItem) (let ((janon (make-instance 'JAnonymous_org_allbinary_image_gui_ImageToolJFrame_13))) (setf (slot-value janon 'jcallbacks) (vector (lambda (janonSelf l_evt) 
  (let ()
    (cl-block jreturn
                (jm_canvasImagesJMenuItemActionPerformed_1 this l_evt)))))) (JR.superInit "ActionListener" 0 janon ) janon))
        (jm_add_1 (JR.lexicalField this 'f_processingJMenu) (JR.lexicalField this 'f_canvasImagesJMenuItem))
        (jm_setText_1 (JR.lexicalField this 'f_createIconImagesJMenuItem) "Create Icon Image(s)")
        (jm_addActionListener_1 (JR.lexicalField this 'f_createIconImagesJMenuItem) (let ((janon (make-instance 'JAnonymous_org_allbinary_image_gui_ImageToolJFrame_14))) (setf (slot-value janon 'jcallbacks) (vector (lambda (janonSelf l_evt) 
  (let ()
    (cl-block jreturn
                (jm_createIconsJMenuItemActionPerformed_1 this l_evt)))))) (JR.superInit "ActionListener" 0 janon ) janon))
        (jm_add_1 (JR.lexicalField this 'f_processingJMenu) (JR.lexicalField this 'f_createIconImagesJMenuItem))
        (jm_add_1 (JR.lexicalField this 'f_mainJMenuBar) (JR.lexicalField this 'f_processingJMenu))
        (jm_setJMenuBar_1 this (JR.lexicalField this 'f_mainJMenuBar))
        (jm_pack_0 this))))

    
(unless (fboundp 'jm_createStripImageJMenuItemActionPerformed_1) (cl-defgeneric jm_createStripImageJMenuItemActionPerformed_1 (this p1)))
(cl-defmethod jm_createStripImageJMenuItemActionPerformed_1 ((this ImageToolJFrame) l_evt)
  (let (l_imageUnifierJPanel)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_imageUnifierJPanel (ImageUnifierJPanel.jnew_1 (JR.lexicalField this 'f_imageProcessorInput)))
            (jm_removeAll_0 (JR.lexicalField this 'f_jPanel1))
            (jm_add_1 (JR.lexicalField this 'f_jPanel1) l_imageUnifierJPanel)
            (jm_updateUI_0 (JR.lexicalField this 'f_jPanel1))
            (setf (ImageToolJFrame.jstatic_imageProcessorInputCompositeInterface) l_imageUnifierJPanel)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "createStripImageJMenuItemActionPerformed" l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_okJButtonActionPerformed_1) (cl-defgeneric jm_okJButtonActionPerformed_1 (this p1)))
(cl-defmethod jm_okJButtonActionPerformed_1 ((this ImageToolJFrame) l_evt)
  (let (l_imageAnalysisResultsArray)
    (cl-block jreturn
        (condition-case jcaught (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) "Starting" this "okJButtonActionPerformed")
            (setf l_imageAnalysisResultsArray (jm_process_2 (ImageAnalysis.jm_getInstance_0) (jm_getBufferedImageArray_0 (JR.lexicalField this 'f_imageProcessorInput)) (jm_getColorRangeInterface_0 this)))
            (jm_removeAll_0 (JR.lexicalField this 'f_jPanel1))
            (jm_add_1 (JR.lexicalField this 'f_jPanel1) (ImageAnalysisResultsJPanel.jnew_1 l_imageAnalysisResultsArray))
            (jm_updateUI_0 (JR.lexicalField this 'f_jPanel1))
            (jm_setVisible_1 (JR.lexicalField this 'f_analysisActionJDialog) nil)
            (setf (ImageToolJFrame.jstatic_imageProcessorInputCompositeInterface) nil)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "okJButtonActionPerformed" l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_processingJMenuActionPerformed_1) (cl-defgeneric jm_processingJMenuActionPerformed_1 (this p1)))
(cl-defmethod jm_processingJMenuActionPerformed_1 ((this ImageToolJFrame) l_evt)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_openImageJMenuItemActionPerformed_1) (cl-defgeneric jm_openImageJMenuItemActionPerformed_1 (this p1)))
(cl-defmethod jm_openImageJMenuItemActionPerformed_1 ((this ImageToolJFrame) l_evt)
  (let ()
    (cl-block jreturn
        (condition-case jcaught (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) "Starting" this "openImageJMenuItemActionPerformed")
            (jm_setVisible_1 (JR.lexicalField this 'f_fileJDialog) t)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "openImageJMenuItemActionPerformed" l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_onFiles_1) (cl-defgeneric jm_onFiles_1 (this p1)))
(cl-defmethod jm_onFiles_1 ((this ImageToolJFrame) l_files)
  (let (l_fileNameIndexValue1 l_fileNameIndexValue2 l_i l_start l_end l_number l_bufferedImageArray l_index)
    (cl-block jreturn
        (condition-case jcaught (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat (JR.concat "Reading " (JR.str (length l_files))) " files.") this "onFiles")
            (Arrays.jm_sort_2 l_files (let ((janon (make-instance 'JAnonymous_org_allbinary_image_gui_ImageToolJFrame_15))) (setf (slot-value janon 'jcallbacks) (vector (lambda (janonSelf l_file1 l_file2) 
  (let (l_fileNameIndexValue1 l_fileNameIndexValue2)
    (cl-block jreturn
                    (setf l_fileNameIndexValue1 (jm_extractIndexNumberIfAnyFromFileName_1 this (jm_getName_0 l_file1)))
                    (setf l_fileNameIndexValue2 (jm_extractIndexNumberIfAnyFromFileName_1 this (jm_getName_0 l_file2)))
                    (cl-return-from jreturn (JR.i32 (- l_fileNameIndexValue1 l_fileNameIndexValue2)))))) (lambda (janonSelf l_name) 
  (let (l_i l_start l_end l_number)
    (cl-block jreturn
                    (setf l_i 0)
                    (condition-case jcaught (progn
                        (setf l_start (JR.i32 (+ (JR.lastIndexOf l_name ?\_) 1)))
                        (setf l_end (JR.lastIndexOf l_name ?\.))
                        (setf l_number (JR.substring l_name l_start l_end))
                        (setf l_i (Integer.jm_parseInt_1 l_number))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
                        (setf l_i 0))) (t (signal (car jcaught) (cdr jcaught))))))
                    (cl-return-from jreturn l_i)))))) (JR.superInit "Comparator" 0 janon ) janon))
            (setf l_bufferedImageArray (JR.newArray nil (length l_files)))
            (progn
                (setf l_index 0)
                (cl-block jbreak (while (< l_index (length l_files))
                    (cl-block jcontinue
                (setf (aref l_bufferedImageArray l_index) (ImageIO.jm_read_1 (aref l_files l_index)))
                (if (null (aref l_bufferedImageArray l_index))
                    (progn
                    (JR.throw (JR.newException "Exception" (JR.concat "Unable to read file: " (JR.str (jm_getPath_0 (aref l_files l_index)))))))))
                    (setf l_index (JR.i32 (+ l_index 1))))))
            (setf (JR.lexicalField this 'f_imageProcessorInput) (ImageProcessorInput.jnew_2 l_files l_bufferedImageArray))
            (jm_setVisible_1 (JR.lexicalField this 'f_fileJDialog) nil)
            (if (not (null (ImageToolJFrame.jstatic_imageProcessorInputCompositeInterface)))
                (progn
                (jm_setImageProcessorInput_1 (ImageToolJFrame.jstatic_imageProcessorInputCompositeInterface) (JR.lexicalField this 'f_imageProcessorInput))))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "onFiles" l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_fileJMenuActionPerformed_1) (cl-defgeneric jm_fileJMenuActionPerformed_1 (this p1)))
(cl-defmethod jm_fileJMenuActionPerformed_1 ((this ImageToolJFrame) l_evt)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_analyzeJMenuItemActionPerformed_1) (cl-defgeneric jm_analyzeJMenuItemActionPerformed_1 (this p1)))
(cl-defmethod jm_analyzeJMenuItemActionPerformed_1 ((this ImageToolJFrame) l_evt)
  (let ()
    (cl-block jreturn
        (condition-case jcaught (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) "Starting" this "analyzeJMenuItemActionPerformed")
            (jm_setVisible_1 (JR.lexicalField this 'f_analysisActionJDialog) t)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "analyzeJMenuItemActionPerformed" l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_generateRotationSpriteJMenuItemActionPerformed_1) (cl-defgeneric jm_generateRotationSpriteJMenuItemActionPerformed_1 (this p1)))
(cl-defmethod jm_generateRotationSpriteJMenuItemActionPerformed_1 ((this ImageToolJFrame) l_evt)
  (let (l_spriteImageJPanel)
    (cl-block jreturn
        (condition-case jcaught (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) "Starting" this "generateRotationSpriteJMenuItemActionPerformed")
            (setf l_spriteImageJPanel (RotationSpriteImageJPanel.jnew_1 (JR.lexicalField this 'f_imageProcessorInput)))
            (jm_removeAll_0 (JR.lexicalField this 'f_jPanel1))
            (jm_add_1 (JR.lexicalField this 'f_jPanel1) l_spriteImageJPanel)
            (jm_updateUI_0 (JR.lexicalField this 'f_jPanel1))
            (setf (ImageToolJFrame.jstatic_imageProcessorInputCompositeInterface) l_spriteImageJPanel)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "generateRotationSpriteJMenuItemActionPerformed" l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_generateSpriteSplitterMenuItemActionPerformed_1) (cl-defgeneric jm_generateSpriteSplitterMenuItemActionPerformed_1 (this p1)))
(cl-defmethod jm_generateSpriteSplitterMenuItemActionPerformed_1 ((this ImageToolJFrame) l_evt)
  (let (l_imageJPanel)
    (cl-block jreturn
        (condition-case jcaught (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) "Starting" this "generateRotationSpriteJMenuItemActionPerformed")
            (setf l_imageJPanel (SpriteSplitterImageJPanel.jnew_1 (JR.lexicalField this 'f_imageProcessorInput)))
            (jm_removeAll_0 (JR.lexicalField this 'f_jPanel1))
            (jm_add_1 (JR.lexicalField this 'f_jPanel1) l_imageJPanel)
            (jm_updateUI_0 (JR.lexicalField this 'f_jPanel1))
            (setf (ImageToolJFrame.jstatic_imageProcessorInputCompositeInterface) l_imageJPanel)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "generateRotationMenuItemActionPerformed" l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_generateRotationMenuItemActionPerformed_1) (cl-defgeneric jm_generateRotationMenuItemActionPerformed_1 (this p1)))
(cl-defmethod jm_generateRotationMenuItemActionPerformed_1 ((this ImageToolJFrame) l_evt)
  (let (l_rotationImageJPanel)
    (cl-block jreturn
        (condition-case jcaught (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) "Starting" this "generateRotationSpriteJMenuItemActionPerformed")
            (setf l_rotationImageJPanel (RotationImageJPanel.jnew_1 (JR.lexicalField this 'f_imageProcessorInput)))
            (jm_removeAll_0 (JR.lexicalField this 'f_jPanel1))
            (jm_add_1 (JR.lexicalField this 'f_jPanel1) l_rotationImageJPanel)
            (jm_updateUI_0 (JR.lexicalField this 'f_jPanel1))
            (setf (ImageToolJFrame.jstatic_imageProcessorInputCompositeInterface) l_rotationImageJPanel)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "generateRotationMenuItemActionPerformed" l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_scaleImagesJMenuItemActionPerformed_1) (cl-defgeneric jm_scaleImagesJMenuItemActionPerformed_1 (this p1)))
(cl-defmethod jm_scaleImagesJMenuItemActionPerformed_1 ((this ImageToolJFrame) l_evt)
  (let (l_resizeImageJPanel)
    (cl-block jreturn
        (condition-case jcaught (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_START) this "scaleImagesJMenuItemActionPerformed")
            (setf l_resizeImageJPanel (ResizeImageJPanel.jnew_1 (JR.lexicalField this 'f_imageProcessorInput)))
            (jm_removeAll_0 (JR.lexicalField this 'f_jPanel1))
            (jm_add_1 (JR.lexicalField this 'f_jPanel1) l_resizeImageJPanel)
            (jm_updateUI_0 (JR.lexicalField this 'f_jPanel1))
            (setf (ImageToolJFrame.jstatic_imageProcessorInputCompositeInterface) l_resizeImageJPanel)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "scaleImagesJMenuItemActionPerformed" l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_createIconsJMenuItemActionPerformed_1) (cl-defgeneric jm_createIconsJMenuItemActionPerformed_1 (this p1)))
(cl-defmethod jm_createIconsJMenuItemActionPerformed_1 ((this ImageToolJFrame) l_evt)
  (let (l_createIconImagesJPanel)
    (cl-block jreturn
        (condition-case jcaught (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_START) this "createIconsJMenuItemActionPerformed")
            (setf l_createIconImagesJPanel (CreateIconImagesJPanel.jnew_1 (JR.lexicalField this 'f_imageProcessorInput)))
            (jm_removeAll_0 (JR.lexicalField this 'f_jPanel1))
            (jm_add_1 (JR.lexicalField this 'f_jPanel1) l_createIconImagesJPanel)
            (jm_updateUI_0 (JR.lexicalField this 'f_jPanel1))
            (setf (ImageToolJFrame.jstatic_imageProcessorInputCompositeInterface) l_createIconImagesJPanel)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "scaleImagesJMenuItemActionPerformed" l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_canvasImagesJMenuItemActionPerformed_1) (cl-defgeneric jm_canvasImagesJMenuItemActionPerformed_1 (this p1)))
(cl-defmethod jm_canvasImagesJMenuItemActionPerformed_1 ((this ImageToolJFrame) l_evt)
  (let (l_resizeImageJPanel)
    (cl-block jreturn
        (condition-case jcaught (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_START) this "canvasImagesJMenuItemActionPerformed")
            (setf l_resizeImageJPanel (CanvasImageJPanel.jnew_1 (JR.lexicalField this 'f_imageProcessorInput)))
            (jm_removeAll_0 (JR.lexicalField this 'f_jPanel1))
            (jm_add_1 (JR.lexicalField this 'f_jPanel1) l_resizeImageJPanel)
            (jm_updateUI_0 (JR.lexicalField this 'f_jPanel1))
            (setf (ImageToolJFrame.jstatic_imageProcessorInputCompositeInterface) l_resizeImageJPanel)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "scaleImagesJMenuItemActionPerformed" l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_generateMirrorSpriteMenuItemActionPerformed_1) (cl-defgeneric jm_generateMirrorSpriteMenuItemActionPerformed_1 (this p1)))
(cl-defmethod jm_generateMirrorSpriteMenuItemActionPerformed_1 ((this ImageToolJFrame) l_evt)
  (let (l_spriteImageJPanel)
    (cl-block jreturn
        (condition-case jcaught (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) "Starting" this "generateMirrorSpriteJMenuItemActionPerformed")
            (setf l_spriteImageJPanel (MirrorSpriteImageJPanel.jnew_1 (JR.lexicalField this 'f_imageProcessorInput)))
            (jm_removeAll_0 (JR.lexicalField this 'f_jPanel1))
            (jm_add_1 (JR.lexicalField this 'f_jPanel1) l_spriteImageJPanel)
            (jm_updateUI_0 (JR.lexicalField this 'f_jPanel1))
            (setf (ImageToolJFrame.jstatic_imageProcessorInputCompositeInterface) l_spriteImageJPanel)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "generateMirrorSpriteJMenuItemActionPerformed" l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_mirrorJMenuItemActionPerformed_1) (cl-defgeneric jm_mirrorJMenuItemActionPerformed_1 (this p1)))
(cl-defmethod jm_mirrorJMenuItemActionPerformed_1 ((this ImageToolJFrame) l_evt)
  (let (l_mirrorImageJPanel)
    (cl-block jreturn
        (condition-case jcaught (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) "Starting" this "generateMirrorJMenuItemActionPerformed")
            (setf l_mirrorImageJPanel (MirrorImageJPanel.jnew_1 (JR.lexicalField this 'f_imageProcessorInput)))
            (jm_removeAll_0 (JR.lexicalField this 'f_jPanel1))
            (jm_add_1 (JR.lexicalField this 'f_jPanel1) l_mirrorImageJPanel)
            (jm_updateUI_0 (JR.lexicalField this 'f_jPanel1))
            (setf (ImageToolJFrame.jstatic_imageProcessorInputCompositeInterface) l_mirrorImageJPanel)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "generateMirrorJMenuItemActionPerformed" l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_getColorRangeInterface_0) (cl-defgeneric jm_getColorRangeInterface_0 (this)))
(cl-defmethod jm_getColorRangeInterface_0 ((this ImageToolJFrame))
  (let (l_colorRangeInterface)
    (cl-block jreturn
        (setf l_colorRangeInterface (ColorRange.jnew_0))
        (jm_setMinRed_1 l_colorRangeInterface (jm_intValue_0 (jm_getText_0 (jm_getMinRedJTextField_0 this))))
        (jm_setMaxRed_1 l_colorRangeInterface (jm_intValue_0 (jm_getText_0 (jm_getMaxRedJTextField_0 this))))
        (jm_setMinGreen_1 l_colorRangeInterface (jm_intValue_0 (jm_getText_0 (jm_getMinGreenJTextField_0 this))))
        (jm_setMaxGreen_1 l_colorRangeInterface (jm_intValue_0 (jm_getText_0 (jm_getMaxGreenJTextField_0 this))))
        (jm_setMinBlue_1 l_colorRangeInterface (jm_intValue_0 (jm_getText_0 (jm_getMinBlueJTextField_0 this))))
        (jm_setMaxBlue_1 l_colorRangeInterface (jm_intValue_0 (jm_getText_0 (jm_getMaxBlueJTextField_0 this))))
        (cl-return-from jreturn l_colorRangeInterface))))

    
(unless (fboundp 'jm_getMaxBlueJTextField_0) (cl-defgeneric jm_getMaxBlueJTextField_0 (this)))
(cl-defmethod jm_getMaxBlueJTextField_0 ((this ImageToolJFrame))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_maxBlueJTextField)))))

    
(unless (fboundp 'jm_setMaxBlueJTextField_1) (cl-defgeneric jm_setMaxBlueJTextField_1 (this p1)))
(cl-defmethod jm_setMaxBlueJTextField_1 ((this ImageToolJFrame) l_maxBlueJTextField)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_maxBlueJTextField) (JR.lexicalField this 'f_maxBlueJTextField)))))

    
(unless (fboundp 'jm_getMaxGreenJTextField_0) (cl-defgeneric jm_getMaxGreenJTextField_0 (this)))
(cl-defmethod jm_getMaxGreenJTextField_0 ((this ImageToolJFrame))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_maxGreenJTextField)))))

    
(unless (fboundp 'jm_setMaxGreenJTextField_1) (cl-defgeneric jm_setMaxGreenJTextField_1 (this p1)))
(cl-defmethod jm_setMaxGreenJTextField_1 ((this ImageToolJFrame) l_maxGreenJTextField)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_maxGreenJTextField) (JR.lexicalField this 'f_maxGreenJTextField)))))

    
(unless (fboundp 'jm_getMaxRedJTextField_0) (cl-defgeneric jm_getMaxRedJTextField_0 (this)))
(cl-defmethod jm_getMaxRedJTextField_0 ((this ImageToolJFrame))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_maxRedJTextField)))))

    
(unless (fboundp 'jm_setMaxRedJTextField_1) (cl-defgeneric jm_setMaxRedJTextField_1 (this p1)))
(cl-defmethod jm_setMaxRedJTextField_1 ((this ImageToolJFrame) l_maxRedJTextField)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_maxRedJTextField) (JR.lexicalField this 'f_maxRedJTextField)))))

    
(unless (fboundp 'jm_getMinBlueJTextField_0) (cl-defgeneric jm_getMinBlueJTextField_0 (this)))
(cl-defmethod jm_getMinBlueJTextField_0 ((this ImageToolJFrame))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_minBlueJTextField)))))

    
(unless (fboundp 'jm_setMinBlueJTextField_1) (cl-defgeneric jm_setMinBlueJTextField_1 (this p1)))
(cl-defmethod jm_setMinBlueJTextField_1 ((this ImageToolJFrame) l_minBlueJTextField)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_minBlueJTextField) (JR.lexicalField this 'f_minBlueJTextField)))))

    
(unless (fboundp 'jm_getMinGreenJTextField_0) (cl-defgeneric jm_getMinGreenJTextField_0 (this)))
(cl-defmethod jm_getMinGreenJTextField_0 ((this ImageToolJFrame))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_minGreenJTextField)))))

    
(unless (fboundp 'jm_setMinGreenJTextField_1) (cl-defgeneric jm_setMinGreenJTextField_1 (this p1)))
(cl-defmethod jm_setMinGreenJTextField_1 ((this ImageToolJFrame) l_minGreenJTextField)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_minGreenJTextField) (JR.lexicalField this 'f_minGreenJTextField)))))

    
(unless (fboundp 'jm_getMinRedJTextField_0) (cl-defgeneric jm_getMinRedJTextField_0 (this)))
(cl-defmethod jm_getMinRedJTextField_0 ((this ImageToolJFrame))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_minRedJTextField)))))

    
(unless (fboundp 'jm_setMinRedJTextField_1) (cl-defgeneric jm_setMinRedJTextField_1 (this p1)))
(cl-defmethod jm_setMinRedJTextField_1 ((this ImageToolJFrame) l_minRedJTextField)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_minRedJTextField) (JR.lexicalField this 'f_minRedJTextField)))))
(JR.inheritStatics "ImageToolJFrame" "JFrame")
(JR.inheritStatics "ImageToolJFrame" "FileJDialogListenerInterface")


(JR.classPackage "ImageToolJFrame" "org.allbinary.image.gui")

(defclass JAnonymous_org_allbinary_image_gui_ImageToolJFrame_1 (ActionListener) ((jcallbacks :initform [])))
(JR.defmethod jm_actionPerformed_1 ((this JAnonymous_org_allbinary_image_gui_ImageToolJFrame_1) l_evt) (funcall (aref (slot-value this 'jcallbacks) 0) this l_evt))

(defclass JAnonymous_org_allbinary_image_gui_ImageToolJFrame_2 (ActionListener) ((jcallbacks :initform [])))
(JR.defmethod jm_actionPerformed_1 ((this JAnonymous_org_allbinary_image_gui_ImageToolJFrame_2) l_evt) (funcall (aref (slot-value this 'jcallbacks) 0) this l_evt))

(defclass JAnonymous_org_allbinary_image_gui_ImageToolJFrame_3 (ActionListener) ((jcallbacks :initform [])))
(JR.defmethod jm_actionPerformed_1 ((this JAnonymous_org_allbinary_image_gui_ImageToolJFrame_3) l_evt) (funcall (aref (slot-value this 'jcallbacks) 0) this l_evt))

(defclass JAnonymous_org_allbinary_image_gui_ImageToolJFrame_4 (ActionListener) ((jcallbacks :initform [])))
(JR.defmethod jm_actionPerformed_1 ((this JAnonymous_org_allbinary_image_gui_ImageToolJFrame_4) l_evt) (funcall (aref (slot-value this 'jcallbacks) 0) this l_evt))

(defclass JAnonymous_org_allbinary_image_gui_ImageToolJFrame_5 (ActionListener) ((jcallbacks :initform [])))
(JR.defmethod jm_actionPerformed_1 ((this JAnonymous_org_allbinary_image_gui_ImageToolJFrame_5) l_evt) (funcall (aref (slot-value this 'jcallbacks) 0) this l_evt))

(defclass JAnonymous_org_allbinary_image_gui_ImageToolJFrame_6 (ActionListener) ((jcallbacks :initform [])))
(JR.defmethod jm_actionPerformed_1 ((this JAnonymous_org_allbinary_image_gui_ImageToolJFrame_6) l_evt) (funcall (aref (slot-value this 'jcallbacks) 0) this l_evt))

(defclass JAnonymous_org_allbinary_image_gui_ImageToolJFrame_7 (ActionListener) ((jcallbacks :initform [])))
(JR.defmethod jm_actionPerformed_1 ((this JAnonymous_org_allbinary_image_gui_ImageToolJFrame_7) l_evt) (funcall (aref (slot-value this 'jcallbacks) 0) this l_evt))

(defclass JAnonymous_org_allbinary_image_gui_ImageToolJFrame_8 (ActionListener) ((jcallbacks :initform [])))
(JR.defmethod jm_actionPerformed_1 ((this JAnonymous_org_allbinary_image_gui_ImageToolJFrame_8) l_evt) (funcall (aref (slot-value this 'jcallbacks) 0) this l_evt))

(defclass JAnonymous_org_allbinary_image_gui_ImageToolJFrame_9 (ActionListener) ((jcallbacks :initform [])))
(JR.defmethod jm_actionPerformed_1 ((this JAnonymous_org_allbinary_image_gui_ImageToolJFrame_9) l_evt) (funcall (aref (slot-value this 'jcallbacks) 0) this l_evt))

(defclass JAnonymous_org_allbinary_image_gui_ImageToolJFrame_10 (ActionListener) ((jcallbacks :initform [])))
(JR.defmethod jm_actionPerformed_1 ((this JAnonymous_org_allbinary_image_gui_ImageToolJFrame_10) l_evt) (funcall (aref (slot-value this 'jcallbacks) 0) this l_evt))

(defclass JAnonymous_org_allbinary_image_gui_ImageToolJFrame_11 (ActionListener) ((jcallbacks :initform [])))
(JR.defmethod jm_actionPerformed_1 ((this JAnonymous_org_allbinary_image_gui_ImageToolJFrame_11) l_evt) (funcall (aref (slot-value this 'jcallbacks) 0) this l_evt))

(defclass JAnonymous_org_allbinary_image_gui_ImageToolJFrame_12 (ActionListener) ((jcallbacks :initform [])))
(JR.defmethod jm_actionPerformed_1 ((this JAnonymous_org_allbinary_image_gui_ImageToolJFrame_12) l_evt) (funcall (aref (slot-value this 'jcallbacks) 0) this l_evt))

(defclass JAnonymous_org_allbinary_image_gui_ImageToolJFrame_13 (ActionListener) ((jcallbacks :initform [])))
(JR.defmethod jm_actionPerformed_1 ((this JAnonymous_org_allbinary_image_gui_ImageToolJFrame_13) l_evt) (funcall (aref (slot-value this 'jcallbacks) 0) this l_evt))

(defclass JAnonymous_org_allbinary_image_gui_ImageToolJFrame_14 (ActionListener) ((jcallbacks :initform [])))
(JR.defmethod jm_actionPerformed_1 ((this JAnonymous_org_allbinary_image_gui_ImageToolJFrame_14) l_evt) (funcall (aref (slot-value this 'jcallbacks) 0) this l_evt))

(defclass JAnonymous_org_allbinary_image_gui_ImageToolJFrame_15 (Comparator) ((jcallbacks :initform [])))
(JR.defmethod jm_compare_2 ((this JAnonymous_org_allbinary_image_gui_ImageToolJFrame_15) l_file1 l_file2) (funcall (aref (slot-value this 'jcallbacks) 0) this l_file1 l_file2))

(JR.defmethod jm_extractIndexNumberIfAnyFromFileName_1 ((this JAnonymous_org_allbinary_image_gui_ImageToolJFrame_15) l_name) (funcall (aref (slot-value this 'jcallbacks) 1) this l_name))

